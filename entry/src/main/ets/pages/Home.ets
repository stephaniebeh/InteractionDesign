import { Theme } from '../common/Theme';
import { ReasoningCard } from '../components/ReasoningCard';
import { ProfileStore } from '../common/ProfileStore';
import { InteractionStore, SavedInteraction } from '../common/InteractionStore';

type AgentState =
  | 'idle'
  | 'listening'
  | 'interpreting'
  | 'contexts'
  | 'tools'
  | 'actions'
  | 'confirm'
  | 'saved';

interface ContextOption {
  id: string;
  title: string;
  description: string;
  tools: string[];
  actions: ActionOption[];
}

interface ActionOption {
  id: string;
  icon: string;
  label: string;
  detail: string;
}

const INTERPRET_DELAY_MS: number = 900;
const STEP_TRANSITION_MS: number = 500;

@Component
export struct Home {
  @StorageLink(ProfileStore.VISITING) visitingLocation: string = '';
  @StorageLink(ProfileStore.ORIGIN) originCountry: string = '';
  @StorageLink(ProfileStore.DURATION) visitDuration: string = '';
  @StorageLink(ProfileStore.LOCAL_LANGUAGE) localLanguage: string = '';
  @State agentState: AgentState = 'idle';
  @State isHolding: boolean = false;
  @State contextIndex: number = 0;
  @State selectedActionIndex: number = -1;
  @State editableResponse: string = '';

  private timerIds: number[] = [];

  private contextOptions: ContextOption[] = [
    {
      id: 'ctx_1',
      title: 'Seat offer',
      description: 'Uncle is offering you the empty seat — a friendly hawker-centre gesture.',
      tools: ['gesture_lexicon', 'hawker_customs_db', 'seating_norms_sg'],
      actions: [
        { id: 'a1', icon: '💬', label: 'Say thank you', detail: 'Say: "谢谢，可以吗？" and sit down' },
        { id: 'a2', icon: '👋', label: 'Nod and sit', detail: 'Smile, nod once, and take the seat quietly' },
        { id: 'a3', icon: '🙏', label: 'Decline politely', detail: 'Say: "不用了，谢谢" if you do not want the seat' }
      ]
    },
    {
      id: 'ctx_2',
      title: 'Seat warning',
      description: 'He may be warning the seat is wet, broken, or reserved for someone else.',
      tools: ['risk_signals_db', 'local_warning_patterns'],
      actions: [
        { id: 'a4', icon: '👀', label: 'Check the seat', detail: 'Look for wet tissue, reserved item, or damage' },
        { id: 'a5', icon: '💬', label: 'Ask to confirm', detail: 'Say: "这个位子有人吗？"' },
        { id: 'a6', icon: '🚶', label: 'Find another seat', detail: 'Move on without sitting — safest default' }
      ]
    },
    {
      id: 'ctx_3',
      title: 'Queue question',
      description: 'He could be asking if you are saving the seat for someone in the queue.',
      tools: ['queue_etiquette_sg', 'spoken_hokkien_phrases'],
      actions: [
        { id: 'a7', icon: '💬', label: 'Clarify intent', detail: 'Say: "我没有留位，你可以坐"' },
        { id: 'a8', icon: '✋', label: 'Hold up one finger', detail: 'Signal "wait" if someone is fetching food' },
        { id: 'a9', icon: '🔄', label: 'Offer to move', detail: 'Stand up and offer the seat if it was a misunderstanding' }
      ]
    }
  ];

  private clearTimers(): void {
    this.timerIds.forEach((id: number) => {
      clearTimeout(id);
    });
    this.timerIds = [];
  }

  private schedule(fn: () => void, delayMs: number): void {
    const id = setTimeout(fn, delayMs);
    this.timerIds.push(id);
  }

  private resetAgent(): void {
    this.clearTimers();
    this.agentState = 'idle';
    this.isHolding = false;
    this.contextIndex = 0;
    this.selectedActionIndex = -1;
    this.editableResponse = '';
  }

  private onHoldStart(): void {
    if (this.agentState !== 'idle') {
      return;
    }
    this.isHolding = true;
    this.agentState = 'listening';
  }

  private onHoldEnd(): void {
    if (this.agentState !== 'listening' || !this.isHolding) {
      return;
    }
    this.isHolding = false;
    this.agentState = 'interpreting';

    this.schedule(() => {
      this.agentState = 'contexts';
    }, INTERPRET_DELAY_MS);
  }

  private confirmContext(): void {
    this.agentState = 'tools';
    this.schedule(() => {
      this.agentState = 'actions';
    }, STEP_TRANSITION_MS);
  }

  private selectAction(index: number): void {
    this.selectedActionIndex = index;
    this.editableResponse = this.getCurrentContext().actions[index].detail;
    this.schedule(() => {
      this.agentState = 'confirm';
    }, 300);
  }

  private saveInteraction(): void {
    const context = this.getCurrentContext();
    const action = context.actions[this.selectedActionIndex];
    const record: SavedInteraction = {
      id: `${Date.now()}`,
      location: this.visitingLocation.length > 0 ? this.visitingLocation : 'Singapore',
      context: 'Uncle pointed at empty seat, spoke quickly in Hokkien',
      interpretation: context.description,
      action: this.editableResponse.length > 0 ? this.editableResponse : action.detail,
      timestamp: InteractionStore.formatTimestamp(),
      accentColor: Theme.ACCENT
    };
    InteractionStore.save(record);
    this.agentState = 'saved';
  }

  private getCurrentContext(): ContextOption {
    return this.contextOptions[this.contextIndex];
  }

  private getStatusText(): string {
    switch (this.agentState) {
      case 'listening':
        return 'Hold to capture — release when done';
      case 'interpreting':
        return 'Interpreting audio…';
      case 'contexts':
        return 'Swipe to find the right context';
      case 'tools':
        return 'Selecting tools for this context';
      case 'actions':
        return 'Choose an actionable response';
      case 'confirm':
        return 'Confirm or edit your response';
      case 'saved':
        return 'Interaction saved to memory';
      default:
        return 'Hold mic to speak';
    }
  }

  private isStatusActive(): boolean {
    return this.agentState !== 'idle' && this.agentState !== 'saved';
  }

  @Builder
  HoldMicButton() {
    Column({ space: Theme.SPACING_MD }) {
      Stack() {
        Circle({ width: 160, height: 160 })
          .fill(Theme.ACCENT_GLOW)
          .blur(24)
          .opacity(this.isHolding ? 1 : 0.55)

        Circle({ width: 120, height: 120 })
          .fill(Theme.BG_ELEVATED)
          .stroke(this.isHolding ? Theme.ACCENT : Theme.BORDER)
          .strokeWidth(this.isHolding ? 3 : 2)
          .shadow({
            radius: this.isHolding ? 32 : 12,
            color: Theme.ACCENT_GLOW,
            offsetX: 0,
            offsetY: 0
          })
          .scale({ x: this.isHolding ? 1.08 : 1, y: this.isHolding ? 1.08 : 1 })
          .animation({ duration: 200, curve: Curve.EaseOut })

        Text('🎙')
          .fontSize(40)
      }
      .onTouch((event: TouchEvent) => {
        if (event.type === TouchType.Down) {
          this.onHoldStart();
        } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
          this.onHoldEnd();
        }
      })

      Text(this.isHolding ? 'Release to send' : 'Hold to speak')
        .fontSize(13)
        .fontColor(this.isHolding ? Theme.ACCENT : Theme.TEXT_MUTED)
    }
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  ContextSwiper() {
    Column({ space: Theme.SPACING_MD }) {
      Text('Swipe until the correct context appears')
        .fontSize(12)
        .fontColor(Theme.ACCENT)
        .fontWeight(FontWeight.Medium)
        .width('100%')

      Swiper() {
        ForEach(this.contextOptions, (ctx: ContextOption) => {
          Column({ space: Theme.SPACING_MD }) {
            Text(ctx.title)
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(Theme.TEXT_PRIMARY)

            Text(ctx.description)
              .fontSize(14)
              .fontColor(Theme.TEXT_SECONDARY)
              .lineHeight(22)
          }
          .width('100%')
          .height(180)
          .padding(Theme.SPACING_LG)
          .justifyContent(FlexAlign.Center)
          .backgroundColor(Theme.BG_CARD)
          .borderRadius(Theme.RADIUS_LG)
          .border({ width: 1.5, color: Theme.ACCENT_DIM })
        }, (ctx: ContextOption) => ctx.id)
      }
      .width('100%')
      .height(200)
      .indicator(true)
      .loop(false)
      .index(this.contextIndex)
      .onChange((index: number) => {
        this.contextIndex = index;
      })

      Button('This context is correct')
        .width('100%')
        .height(48)
        .fontColor(Theme.BG_PRIMARY)
        .backgroundColor(Theme.ACCENT)
        .borderRadius(Theme.RADIUS_MD)
        .onClick(() => {
          this.confirmContext();
        })
    }
    .width('100%')
  }

  @Builder
  ToolsPanel() {
    Column({ space: Theme.SPACING_SM }) {
      ForEach(this.getCurrentContext().tools, (tool: string) => {
        Row({ space: Theme.SPACING_SM }) {
          Text('⚙')
            .fontSize(14)
            .fontColor(Theme.ACCENT)

          Text(tool)
            .fontSize(14)
            .fontColor(Theme.TEXT_PRIMARY)
        }
        .width('100%')
        .padding(Theme.SPACING_MD)
        .backgroundColor(Theme.BG_ELEVATED)
        .borderRadius(Theme.RADIUS_MD)
      }, (tool: string) => tool)
    }
    .width('100%')
  }

  @Builder
  ActionButton(action: ActionOption, index: number) {
    Button({ type: ButtonType.Normal }) {
      Row({ space: Theme.SPACING_MD }) {
        Text(action.icon)
          .fontSize(22)

        Column({ space: Theme.SPACING_XS }) {
          Text(action.label)
            .fontSize(15)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_PRIMARY)

          Text(action.detail)
            .fontSize(12)
            .fontColor(Theme.TEXT_MUTED)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
    .height(72)
    .backgroundColor(Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_MD)
    .border({ width: 1, color: Theme.BORDER })
    .onClick(() => {
      this.selectAction(index);
    })
  }

  @Builder
  ActionsPanel() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Actionable responses — not just text')
        .fontSize(12)
        .fontColor(Theme.ACCENT)
        .fontWeight(FontWeight.Medium)
        .width('100%')

      ForEach(this.getCurrentContext().actions, (action: ActionOption, index: number) => {
        this.ActionButton(action, index);
      }, (action: ActionOption) => action.id)
    }
    .width('100%')
  }

  @Builder
  ConfirmPanel() {
    Column({ space: Theme.SPACING_MD }) {
      Text('Confirm or edit your response')
        .fontSize(14)
        .fontColor(Theme.TEXT_SECONDARY)
        .width('100%')

      TextArea({ text: this.editableResponse })
        .width('100%')
        .height(100)
        .fontSize(14)
        .fontColor(Theme.TEXT_PRIMARY)
        .backgroundColor(Theme.BG_ELEVATED)
        .borderRadius(Theme.RADIUS_MD)
        .onChange((value: string) => {
          this.editableResponse = value;
        })

      Row({ space: Theme.SPACING_MD }) {
        Button('Edit more')
          .layoutWeight(1)
          .height(44)
          .fontColor(Theme.ACCENT)
          .backgroundColor(Theme.BG_ELEVATED)
          .borderRadius(Theme.RADIUS_MD)
          .onClick(() => {
            this.agentState = 'actions';
          })

        Button('Confirm & save')
          .layoutWeight(1)
          .height(44)
          .fontColor(Theme.BG_PRIMARY)
          .backgroundColor(Theme.ACCENT)
          .borderRadius(Theme.RADIUS_MD)
          .onClick(() => {
            this.saveInteraction();
          })
      }
      .width('100%')
    }
    .width('100%')
  }

  @Builder
  FlowContent() {
    Column({ space: Theme.SPACING_MD }) {
      if (this.agentState === 'listening') {
        this.HoldMicButton()
        Text('Keep holding while someone speaks…')
          .fontSize(13)
          .fontColor(Theme.TEXT_MUTED)
          .textAlign(TextAlign.Center)
          .width('100%')
      }

      if (this.agentState === 'interpreting') {
        ReasoningCard({
          icon: '🔊',
          title: 'Audio interpreted',
          description: 'Mixed Hokkien + pointing gesture · Hawker seating interaction detected',
          stepLabel: 'INTERPRET',
          glowBorder: true
        })
      }

      if (this.agentState === 'contexts') {
        ReasoningCard({
          icon: '◈',
          title: 'Possible contexts found',
          description: 'Swipe through options · tap when one matches what happened',
          stepLabel: 'CONTEXTS',
          glowBorder: true
        })
        this.ContextSwiper()
      }

      if (this.agentState === 'tools' || this.agentState === 'actions' ||
        this.agentState === 'confirm' || this.agentState === 'saved') {
        ReasoningCard({
          icon: '✓',
          title: this.getCurrentContext().title,
          description: this.getCurrentContext().description,
          stepLabel: 'SELECTED',
          glowBorder: false
        })
      }

      if (this.agentState === 'tools') {
        ReasoningCard({
          icon: '⚙',
          title: 'Tools selected',
          description: 'Agent picks tools based on your confirmed context',
          stepLabel: 'TOOLS',
          glowBorder: true,
          footer: (): void => this.ToolsPanel()
        })
      }

      if (this.agentState === 'actions') {
        this.ActionsPanel()
      }

      if (this.agentState === 'confirm') {
        this.ConfirmPanel()
      }

      if (this.agentState === 'saved') {
        ReasoningCard({
          icon: '✦',
          title: 'Saved to memory',
          description: 'This interaction is stored and will inform future context reads.',
          stepLabel: 'MEMORY',
          glowBorder: true
        })

        Button('New interaction')
          .width('100%')
          .height(48)
          .fontColor(Theme.BG_PRIMARY)
          .backgroundColor(Theme.ACCENT)
          .borderRadius(Theme.RADIUS_MD)
          .onClick(() => {
            this.resetAgent();
          })
      }
    }
    .width('100%')
  }

  build() {
    Column() {
      Row() {
        Column({ space: Theme.SPACING_SM }) {
          Text(this.agentState === 'saved' ? 'Agent Complete' : 'Agent Ready')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor(Theme.TEXT_PRIMARY)

          Row({ space: Theme.SPACING_SM }) {
            Circle({ width: 8, height: 8 })
              .fill(this.isStatusActive() || this.agentState === 'saved' ? Theme.ACCENT : Theme.TEXT_MUTED)

            Text(this.getStatusText())
              .fontSize(14)
              .fontColor(Theme.TEXT_SECONDARY)
          }
          .alignItems(VerticalAlign.Center)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        if (this.agentState !== 'idle') {
          Text('Reset')
            .fontSize(13)
            .fontColor(Theme.ACCENT)
            .padding({ left: Theme.SPACING_MD, top: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
            .onClick(() => {
              this.resetAgent();
            })
        }
      }
      .width('100%')
      .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

      if (this.agentState === 'idle') {
        Blank()
        this.HoldMicButton()
        Blank()

        Column({ space: Theme.SPACING_SM }) {
          Text(`${this.originCountry || 'Home'} → ${this.visitingLocation || 'abroad'} · ${this.visitDuration || 'your stay'}`)
            .fontSize(13)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_SECONDARY)

          Text(`${this.localLanguage || 'Local language'} · Hold mic when someone speaks`)
            .fontSize(12)
            .fontColor(Theme.TEXT_MUTED)
        }
        .width('100%')
        .padding(Theme.SPACING_LG)
        .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_XL })
        .backgroundColor(Theme.BG_CARD)
        .borderRadius(Theme.RADIUS_LG)
        .border({ width: 1, color: Theme.BORDER })
        .alignItems(HorizontalAlign.Start)
      } else {
        Scroll() {
          this.FlowContent()
        }
        .layoutWeight(1)
        .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_XL })
        .scrollBar(BarState.Off)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
  }
}
