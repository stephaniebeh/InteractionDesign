import { Theme } from '../common/Theme';
import { ReasoningCard } from '../components/ReasoningCard';

type AgentState = 'idle' | 'listening' | 'reasoning' | 'result';

interface InterpretationOption {
  id: string;
  label: string;
  summary: string;
  confidence: string;
}

const STEP_DELAYS: number[] = [0, 800, 1600, 2400, 3200];
const LISTENING_DURATION_MS: number = 600;
const RESULT_DELAY_MS: number = 350;

@Entry
@Component
export struct Home {
  @State agentState: AgentState = 'idle';
  @State currentStep: number = 0;
  @State isReasoning: boolean = false;
  @State selectedOption: number = -1;
  @State showResultCard: boolean = false;
  @State micPulse: boolean = false;

  private timerIds: number[] = [];

  private interpretationOptions: InterpretationOption[] = [
    {
      id: 'opt_1',
      label: 'Seat offer',
      summary: 'He is offering you the empty seat — a friendly gesture common in crowded hawker centres.',
      confidence: 'High · 87%'
    },
    {
      id: 'opt_2',
      label: 'Seat warning',
      summary: 'He may be warning you the seat is wet, broken, or reserved for someone else.',
      confidence: 'Medium · 54%'
    },
    {
      id: 'opt_3',
      label: 'Queue question',
      summary: 'He could be asking if you are saving the seat for someone in the queue.',
      confidence: 'Low · 31%'
    }
  ];

  private clearTimers(): void {
    this.timerIds.forEach((id: number) => {
      clearTimeout(id);
    });
    this.timerIds = [];
  }

  private scheduleStep(step: number, delayMs: number): void {
    const id = setTimeout(() => {
      this.currentStep = step;
      if (step === 5) {
        this.isReasoning = false;
      }
    }, delayMs);
    this.timerIds.push(id);
  }

  private startReasoningPipeline(): void {
    this.clearTimers();
    this.agentState = 'listening';
    this.isReasoning = false;
    this.currentStep = 0;
    this.selectedOption = -1;
    this.showResultCard = false;
    this.micPulse = true;

    const listenId = setTimeout(() => {
      this.agentState = 'reasoning';
      this.isReasoning = true;
      this.micPulse = false;

      for (let i = 0; i < STEP_DELAYS.length; i++) {
        this.scheduleStep(i + 1, STEP_DELAYS[i]);
      }
    }, LISTENING_DURATION_MS);
    this.timerIds.push(listenId);
  }

  private resetAgent(): void {
    this.clearTimers();
    this.agentState = 'idle';
    this.currentStep = 0;
    this.isReasoning = false;
    this.selectedOption = -1;
    this.showResultCard = false;
    this.micPulse = false;
  }

  private handleOptionSelect(index: number): void {
    if (this.selectedOption >= 0) {
      return;
    }
    this.selectedOption = index;

    const resultId = setTimeout(() => {
      this.agentState = 'result';
      this.showResultCard = true;
      this.isReasoning = false;
    }, RESULT_DELAY_MS);
    this.timerIds.push(resultId);
  }

  private getStatusText(): string {
    switch (this.agentState) {
      case 'listening':
        return 'Capturing ambient context…';
      case 'reasoning':
        return 'Agent reasoning in progress';
      case 'result':
        return 'Interpretation ready';
      default:
        return 'Listening system idle';
    }
  }

  private isStatusActive(): boolean {
    return this.agentState === 'listening' || this.agentState === 'reasoning';
  }

  @Builder
  OptionButton(option: InterpretationOption, index: number) {
    Button({ type: ButtonType.Normal }) {
      Row() {
        Column({ space: Theme.SPACING_XS }) {
          Text(option.label)
            .fontSize(14)
            .fontWeight(FontWeight.Medium)
            .fontColor(this.selectedOption === index ? Theme.ACCENT : Theme.TEXT_PRIMARY)

          Text(option.confidence)
            .fontSize(11)
            .fontColor(Theme.TEXT_MUTED)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        if (this.selectedOption === index) {
          Text('✓')
            .fontSize(16)
            .fontColor(Theme.ACCENT)
        }
      }
      .width('100%')
    }
    .width('100%')
    .height(56)
    .backgroundColor(this.selectedOption === index ? Theme.ACCENT_GLOW : Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_MD)
    .border({
      width: 1.5,
      color: this.selectedOption === index ? Theme.ACCENT : Theme.BORDER
    })
    .onClick(() => {
      this.handleOptionSelect(index);
    })
  }

  @Builder
  Step5OptionsPanel() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Select the most likely meaning')
        .fontSize(12)
        .fontColor(Theme.ACCENT)
        .fontWeight(FontWeight.Medium)
        .width('100%')

      ForEach(this.interpretationOptions, (option: InterpretationOption, index: number) => {
        this.OptionButton(option, index);
      }, (option: InterpretationOption) => option.id)
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: 1.5, color: Theme.ACCENT_DIM })
    .shadow({
      radius: 16,
      color: Theme.ACCENT_GLOW,
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  ResultActions() {
    Row({ space: Theme.SPACING_MD }) {
      Button('Save interaction')
        .layoutWeight(1)
        .height(44)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.BG_PRIMARY)
        .backgroundColor(Theme.ACCENT)
        .borderRadius(Theme.RADIUS_MD)

      Button('Edit note')
        .layoutWeight(1)
        .height(44)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.ACCENT)
        .backgroundColor(Theme.BG_ELEVATED)
        .borderRadius(Theme.RADIUS_MD)
        .border({ width: 1, color: Theme.ACCENT_DIM })
    }
    .width('100%')
  }

  @Builder
  ResultFooter() {
    Column({ space: Theme.SPACING_MD }) {
      Column({ space: Theme.SPACING_XS }) {
        Text('Your selection')
          .fontSize(11)
          .fontColor(Theme.TEXT_MUTED)

        Text(this.interpretationOptions[this.selectedOption].label)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.ACCENT)
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      this.ResultActions()
    }
    .width('100%')
  }

  @Builder
  MicButton() {
    Column({ space: Theme.SPACING_MD }) {
      Stack() {
        Circle({ width: 160, height: 160 })
          .fill(Theme.ACCENT_GLOW)
          .blur(24)
          .opacity(this.micPulse ? 1 : 0.6)

        Circle({ width: 120, height: 120 })
          .fill(Theme.BG_ELEVATED)
          .stroke(this.micPulse ? Theme.ACCENT : Theme.BORDER)
          .strokeWidth(2)
          .shadow({
            radius: this.micPulse ? 28 : 12,
            color: Theme.ACCENT_GLOW,
            offsetX: 0,
            offsetY: 0
          })
          .scale({ x: this.micPulse ? 1.06 : 1, y: this.micPulse ? 1.06 : 1 })
          .animation({ duration: 600, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })

        Text('🎙')
          .fontSize(40)
      }
      .onClick(() => {
        if (this.agentState === 'idle') {
          this.startReasoningPipeline();
        }
      })

      Text('Tap to simulate capture')
        .fontSize(13)
        .fontColor(Theme.TEXT_MUTED)
    }
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  ReasoningCardStack() {
    Column({ space: Theme.SPACING_MD }) {
      if (this.showResultCard) {
        ReasoningCard({
          icon: '✦',
          title: 'Final interpretation',
          description: this.interpretationOptions[this.selectedOption].summary,
          stepLabel: 'OUTPUT',
          glowBorder: true,
          footer: this.ResultFooter
        })
      } else {
        if (this.currentStep >= 1) {
          ReasoningCard({
            icon: '📍',
            title: 'Context detection',
            description: 'Hawker centre environment · Maxwell Food Centre · crowded lunch period',
            stepLabel: 'STEP 1',
            glowBorder: this.currentStep === 1
          })
        }

        if (this.currentStep >= 2) {
          ReasoningCard({
            icon: '🔊',
            title: 'Input parsing',
            description: 'Audio captured · Mixed Hokkien phrase with pointing gesture toward empty seat',
            stepLabel: 'STEP 2',
            glowBorder: this.currentStep === 2
          })
        }

        if (this.currentStep >= 3) {
          ReasoningCard({
            icon: '🧠',
            title: 'Intent inference',
            description: 'Social gesture + speech combo · Likely interpersonal seating communication',
            stepLabel: 'STEP 3',
            glowBorder: this.currentStep === 3
          })
        }

        if (this.currentStep >= 4) {
          ReasoningCard({
            icon: '⚙',
            title: 'Tool invocation',
            description: 'Simulated lookup · local_customs_db · gesture_lexicon · hawker_context_rules',
            stepLabel: 'STEP 4',
            glowBorder: this.currentStep === 4
          })
        }

        if (this.currentStep >= 5) {
          ReasoningCard({
            icon: '◈',
            title: 'Candidate interpretations',
            description: 'Three plausible readings found · human confirmation required',
            stepLabel: 'STEP 5',
            glowBorder: this.selectedOption < 0
          })

          this.Step5OptionsPanel()
        }
      }
    }
    .width('100%')
  }

  build() {
    Column() {
      Row() {
        Column({ space: Theme.SPACING_SM }) {
          Text(this.agentState === 'result' ? 'Agent Complete' : 'Agent Ready')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor(Theme.TEXT_PRIMARY)
            .letterSpacing(0.5)

          Row({ space: Theme.SPACING_SM }) {
            Circle({ width: 8, height: 8 })
              .fill(this.isStatusActive() || this.agentState === 'result' ? Theme.ACCENT : Theme.TEXT_MUTED)
              .opacity(this.isStatusActive() ? 1 : 0.8)
              .animation({ duration: 800, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })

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
      .alignItems(VerticalAlign.Center)

      if (this.agentState === 'idle') {
        Blank()

        this.MicButton()

        Blank()

        Column({ space: Theme.SPACING_SM }) {
          Text('Ready for real-world context')
            .fontSize(13)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_SECONDARY)

          Text('Hawker centres · Taxis · Clinics')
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
          Column({ space: Theme.SPACING_MD }) {
            if (this.agentState === 'listening') {
              Column({ space: Theme.SPACING_MD }) {
                this.MicButton()

                Text('Processing audio input…')
                  .fontSize(13)
                  .fontColor(Theme.TEXT_MUTED)
                  .width('100%')
                  .textAlign(TextAlign.Center)
              }
              .width('100%')
              .padding({ top: Theme.SPACING_XL })
            } else {
              this.ReasoningCardStack()
            }
          }
          .width('100%')
          .padding({
            left: Theme.SPACING_LG,
            right: Theme.SPACING_LG,
            top: Theme.SPACING_MD,
            bottom: Theme.SPACING_XL
          })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .edgeEffect(EdgeEffect.Spring)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
  }
}
