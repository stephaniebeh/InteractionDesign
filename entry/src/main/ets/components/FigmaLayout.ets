import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { TripStore } from '../common/TripStore';
import { MockData, ResponseVariant, ContextVariant } from '../common/MockData';
import { NavigationUtil } from '../common/NavigationUtil';
import { TranslationScenarios } from '../common/TranslationScenarios';
import { TranslationPhase, TranslationSessionState } from '../common/TranslationSessionState';
import { TranslationLogEntry } from '../common/SessionLogStore';
import { FrostedGlass } from './FrostedGlass';

/** Shared top bar — centered title with white '<' back control when enabled. */
@Component
export struct ScreenHeaderBar {
  title: string = '';
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };
  onTitleTap: () => void = (): void => {};

  build() {
    Row() {
      if (this.showBack) {
        Text('<')
          .fontSize(22)
          .fontColor(Theme.TEXT_PRIMARY)
          .width(44)
          .height(44)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            this.onBack();
          })
      } else {
        Blank()
          .width(44)
          .height(44)
      }

      Text(this.title)
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor(Theme.TEXT_PRIMARY)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .onClick(() => {
          this.onTitleTap();
        })

      Blank()
        .width(44)
        .height(44)
    }
    .width('100%')
    .height(44)
    .alignItems(VerticalAlign.Center)
  }
}

/** "{name}'s New Trip" wizard header. */
@Component
export struct WizardHeader {
  userName: string = TripStore.getUserName();
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };

  build() {
    ScreenHeaderBar({
      title: `${this.userName}'s New Trip`,
      showBack: this.showBack,
      onBack: this.onBack
    })
  }
}

/** "{name}'s {destination} Trip" session header. */
@Component
export struct TripSessionHeader {
  userName: string = TripStore.getUserName();
  destination: string = '';
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };
  onTitleTap: () => void = (): void => {};

  private formatTitle(): string {
    const place = this.destination.trim();
    if (place.length === 0 || place === 'Trip') {
      return `${this.userName}'s Trip`;
    }
    if (place.endsWith(' Trip')) {
      return `${this.userName}'s ${place}`;
    }
    return `${this.userName}'s ${place} Trip`;
  }

  build() {
    ScreenHeaderBar({
      title: this.formatTitle(),
      showBack: this.showBack,
      onBack: this.onBack,
      onTitleTap: this.onTitleTap
    })
  }
}

/** Full-width country / purpose option — frosted glass tap target. */
@Component
export struct ListOptionButton {
  label: string = '';
  @Prop selected: boolean = false;
  onSelect: () => void = () => {};
  @State private isPressed: boolean = false;

  build() {
    Row() {
      Text(this.label)
        .fontSize(16)
        .fontColor(this.selected ? Theme.TEXT_PRIMARY : Theme.TEXT_SECONDARY)
        .width('100%')
        .textAlign(TextAlign.Start)
    }
    .width('100%')
    .height(52)
    .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })
    .margin({ bottom: Theme.SPACING_SM })
    .alignItems(VerticalAlign.Center)
    .backgroundColor(this.selected ? FrostedGlass.BACKGROUND_SELECTED : FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_MD)
    .border({
      width: Theme.BORDER_WIDTH,
      color: this.selected ? Theme.BORDER_ACCENT : Theme.BORDER
    })
    .opacity(this.isPressed ? 0.7 : 1.0)
    .scale({ x: this.isPressed ? 0.98 : 1.0, y: this.isPressed ? 0.98 : 1.0 })
    .animation({ duration: 100, curve: Curve.EaseOut })
    .onTouch((event: TouchEvent) => {
      if (event.type === TouchType.Down) {
        this.isPressed = true;
      } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
        this.isPressed = false;
      }
    })
    .onClick(() => {
      this.onSelect();
    })
  }
}

/** Home screen trip tile — frosted glass tap target with delete option. */
@Component
export struct HomeTripTile {
  destination: string = '';
  purposeLabel: string = '';
  onTap: () => void = () => {};
  onDelete: () => void = () => {};
  @State private isPressed: boolean = false;
  @State private isDeletePressed: boolean = false;

  build() {
    Row() {
      Column({ space: Theme.SPACING_XS }) {
        Text(this.destination)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
          .textAlign(TextAlign.Center)

        Text(this.purposeLabel)
          .fontSize(14)
          .fontColor(Theme.TEXT_SECONDARY)
          .width('100%')
          .textAlign(TextAlign.Center)
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Center)

      Text('×')
        .fontSize(20)
        .fontColor(this.isDeletePressed ? '#FF6B6B' : Theme.TEXT_MUTED)
        .width(32)
        .height(32)
        .textAlign(TextAlign.Center)
        .opacity(this.isDeletePressed ? 0.7 : 1.0)
        .animation({ duration: 100, curve: Curve.EaseOut })
        .onTouch((event: TouchEvent) => {
          if (event.type === TouchType.Down) {
            this.isDeletePressed = true;
          } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
            this.isDeletePressed = false;
          }
        })
        .onClick(() => {
          this.onDelete();
        })
    }
    .width('100%')
    .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_SM, top: Theme.SPACING_LG, bottom: Theme.SPACING_LG })
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .alignItems(VerticalAlign.Center)
    .opacity(this.isPressed ? 0.7 : 1.0)
    .scale({ x: this.isPressed ? 0.98 : 1.0, y: this.isPressed ? 0.98 : 1.0 })
    .animation({ duration: 100, curve: Curve.EaseOut })
    .onTouch((event: TouchEvent) => {
      if (event.type === TouchType.Down) {
        this.isPressed = true;
      } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
        this.isPressed = false;
      }
    })
    .onClick(() => {
      this.onTap();
    })
  }
}

/** Frosted glass add-trip card with plus icon. */
@Component
export struct AddTripCard {
  onTap: () => void = () => {};
  @State private isPressed: boolean = false;

  build() {
    Column({ space: Theme.SPACING_XS }) {
      Text('+')
        .fontSize(40)
        .fontColor(Theme.ACCENT)
        .fontWeight(FontWeight.Normal)

      Text('click to add trip')
        .fontSize(11)
        .fontColor(Theme.TEXT_MUTED)
        .textAlign(TextAlign.Center)
    }
    .width('80%')
    .constraintSize({ maxWidth: 320 })
    .height(154)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .opacity(this.isPressed ? 0.7 : 1.0)
    .scale({ x: this.isPressed ? 0.95 : 1.0, y: this.isPressed ? 0.95 : 1.0 })
    .animation({ duration: 100, curve: Curve.EaseOut })
    .onTouch((event: TouchEvent) => {
      if (event.type === TouchType.Down) {
        this.isPressed = true;
      } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
        this.isPressed = false;
      }
    })
    .onClick(() => {
      this.onTap();
    })
  }
}

export interface SpeakerPanelState {
  statusText: string;
  chinese: string;
  english: string;
  toneTag: string;
  showGenerating: boolean;
}

export interface ResponsePanelState {
  statusText: string;
  english: string;
  chinese: string;
  phonetic: string;
  toneTag: string;
  showGenerating: boolean;
}

/** Camera-style blinking recording indicator. */
@Component
struct RecordingIndicatorDot {
  @Prop dotSize: number = 10;
  @State isBright: boolean = false;

  aboutToAppear(): void {
    this.isBright = true;
  }

  build() {
    Stack() {
      Circle({ width: this.dotSize + 8, height: this.dotSize + 8 })
        .fill('rgba(239, 68, 68, 0.35)')
        .scale({ x: this.isBright ? 1.2 : 0.85, y: this.isBright ? 1.2 : 0.85 })
        .animation({ duration: 900, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })

      Circle({ width: this.dotSize, height: this.dotSize })
        .fill('#EF4444')
        .opacity(this.isBright ? 1 : 0.35)
        .animation({ duration: 900, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })
    }
    .width(this.dotSize + 8)
    .height(this.dotSize + 8)
  }
}

/** Pulsing status label for listening / loading states. */
@Component
struct ListeningStatusText {
  label: string = 'listening...';
  @State isBright: boolean = false;

  aboutToAppear(): void {
    this.isBright = true;
  }

  build() {
    Text(this.label)
      .fontSize(15)
      .fontColor(Theme.ACCENT)
      .width('100%')
      .opacity(this.isBright ? 1 : 0.4)
      .animation({ duration: 900, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })
  }
}

/** Speaker card — driven by session phase. */
@Component
export struct SpeakerPanel {
  @Prop phase: TranslationPhase = 'listening';
  @Prop speakerChinese: string = '';
  @Prop speakerEnglish: string = '';

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Speaker')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')

      if (TranslationSessionState.speakerStatus(this.phase).length > 0) {
        Row({ space: Theme.SPACING_SM }) {
          RecordingIndicatorDot({ dotSize: 10 })
          ListeningStatusText({ label: TranslationSessionState.speakerStatus(this.phase) })
        }
        .width('100%')
        .alignItems(VerticalAlign.Center)
      }

      if (this.speakerChinese.length > 0) {
        Text(this.speakerChinese)
          .fontSize(17)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
          .lineHeight(26)
      }

      if (this.speakerEnglish.length > 0) {
        Text(this.speakerEnglish)
          .fontSize(15)
          .fontColor(Theme.TEXT_SECONDARY)
          .width('100%')
          .lineHeight(22)
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .alignItems(HorizontalAlign.Start)
  }
}

/** Choose context card — swipe between possible interpretations. */
@Component
export struct ConfirmContextPanel {
  @Prop phase: TranslationPhase = 'listening';
  @Prop label: string = '';

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Choose Context')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')

      if (TranslationSessionState.contextStatus(this.phase).length > 0) {
        ListeningStatusText({ label: TranslationSessionState.contextStatus(this.phase) })
      } else if (this.label.length > 0) {
        Text(this.label)
          .fontSize(15)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .alignItems(HorizontalAlign.Start)
  }
}

/** Response card — driven by session phase. */
@Component
export struct ResponsePanel {
  @Prop phase: TranslationPhase = 'listening';
  @Prop english: string = '';
  @Prop chinese: string = '';
  @Prop phonetic: string = '';
  @Prop toneLabel: string = '';

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Response')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')

      if (TranslationSessionState.responseStatus(this.phase).length > 0) {
        ListeningStatusText({ label: TranslationSessionState.responseStatus(this.phase) })
      }

      if (this.english.length > 0) {
        Text(this.english)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
      }

      if (this.chinese.length > 0) {
        Text(this.chinese)
          .fontSize(16)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
      }

      if (this.phonetic.length > 0) {
        Text(this.phonetic)
          .fontSize(13)
          .fontColor(Theme.TEXT_MUTED)
          .fontStyle(FontStyle.Italic)
          .width('100%')
      }

      if (this.toneLabel.length > 0) {
        Text(this.toneLabel)
          .fontSize(12)
          .fontColor(Theme.ACCENT)
          .width('100%')
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND_SELECTED)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER_ACCENT })
    .alignItems(HorizontalAlign.Start)
  }
}

/** Set Tone bar — frosted glass tap target. */
@Component
export struct SetToneBar {
  build() {
    Row() {
      Text('Set Tone')
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_PRIMARY)
        .layoutWeight(1)

      Text('›')
        .fontSize(18)
        .fontColor(Theme.TEXT_MUTED)
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
  }
}

/** Log entry card for trip session history. */
@Component
export struct SessionLogCard {
  @Prop entry: TranslationLogEntry = {
    id: '',
    tripId: '',
    timestamp: '',
    speakerChinese: '',
    speakerEnglish: '',
    speakerTone: '',
    contextLabel: '',
    contextExplanation: '',
    interactionSummary: '',
    responseEnglish: '',
    responseChinese: '',
    responsePhonetic: '',
    responseTone: ''
  };

  @Builder
  LogSection(title: string, body: string, accent: boolean = false) {
    Column({ space: Theme.SPACING_XS }) {
      Text(title)
        .fontSize(11)
        .fontColor(accent ? Theme.ACCENT : Theme.TEXT_MUTED)
        .fontWeight(FontWeight.Medium)
        .width('100%')

      Text(body)
        .fontSize(14)
        .fontColor(accent ? Theme.TEXT_PRIMARY : Theme.TEXT_SECONDARY)
        .width('100%')
        .lineHeight(22)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }

  build() {
    Column({ space: Theme.SPACING_MD }) {
      Row() {
        Text(this.entry.timestamp)
          .fontSize(12)
          .fontColor(Theme.TEXT_MUTED)
          .layoutWeight(1)

        Circle({ width: 8, height: 8 })
          .fill(Theme.ACCENT)
      }
      .width('100%')

      this.LogSection('Speaker said', `${this.entry.speakerChinese}\n${this.entry.speakerEnglish}\n${this.entry.speakerTone}`)

      this.LogSection('Context chosen', `${this.entry.contextLabel}\n${this.entry.contextExplanation}`, true)

      Column({ space: Theme.SPACING_XS }) {
        Text('Interaction')
          .fontSize(11)
          .fontColor(Theme.ACCENT)
          .fontWeight(FontWeight.Medium)
          .width('100%')

        Text(this.entry.interactionSummary)
          .fontSize(14)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
          .lineHeight(22)
      }
      .width('100%')
      .padding(Theme.SPACING_MD)
      .backgroundColor(FrostedGlass.BACKGROUND_SELECTED)
      .borderRadius(Theme.RADIUS_MD)
      .alignItems(HorizontalAlign.Start)

      this.LogSection(
        'Your response',
        `${this.entry.responseEnglish}\n${this.entry.responseChinese}\n${this.entry.responsePhonetic}\n${this.entry.responseTone}`,
        true
      )
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .alignItems(HorizontalAlign.Start)
  }
}

/** Tappable bar linking to trip session history. */
@Component
export struct SessionHistoryBar {
  tripId: string = '';
  sessionCount: number = 0;

  private openHistory(): void {
    const resolvedTripId = this.tripId.length > 0 ? this.tripId : NavigationUtil.getTripId();
    if (resolvedTripId.length > 0) {
      NavigationUtil.goTripHistory(resolvedTripId);
    }
  }

  build() {
    Row() {
      Column({ space: Theme.SPACING_XS }) {
        Text('Session history')
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.TEXT_PRIMARY)

        Text(this.sessionCount > 0 ?
          `${this.sessionCount} saved translation${this.sessionCount === 1 ? '' : 's'}` :
          'View past translations and explanations')
          .fontSize(12)
          .fontColor(Theme.TEXT_MUTED)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Text('›')
        .fontSize(20)
        .fontColor(Theme.TEXT_MUTED)
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .clip(true)
    .onClick(() => {
      this.openHistory();
    })
  }
}

/** Swipe hint footer from Figma. */
@Component
export struct GestureFooter {
  build() {
    Column({ space: Theme.SPACING_XS }) {
      Text('swipe down to return to trip')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')
        .textAlign(TextAlign.Center)

      Text('swipe left or right on context to change response')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')
        .textAlign(TextAlign.Center)
    }
    .width('100%')
    .padding({ top: Theme.SPACING_LG, bottom: Theme.SPACING_MD })
  }
}

/** Shared translation session — fixed background, card carousel for responses. */
@Component
export struct TranslationSessionShell {
  userName: string = TripStore.getUserName();
  @Prop destination: string = '';
  @Prop scenarioIndex: number = 0;
  @Prop phase: TranslationPhase = 'listening';
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };
  onTitleTap: () => void = (): void => {};
  @Link carouselIndex: number;
  @Link contextIndex: number;

  build() {
    Column() {
      TripSessionHeader({
        userName: this.userName,
        destination: this.destination,
        showBack: this.showBack,
        onBack: this.onBack,
        onTitleTap: (): void => {
          this.onTitleTap();
        }
      })

      SpeakerPanel({
        phase: this.phase,
        speakerChinese: TranslationSessionState.speakerChinese(
          this.phase,
          TranslationScenarios.getScenario(this.scenarioIndex)
        ),
        speakerEnglish: TranslationSessionState.speakerEnglish(
          this.phase,
          this.scenarioIndex,
          this.contextIndex
        )
      })
        .margin({ top: Theme.SPACING_MD })

      if (TranslationSessionState.showContextSwiper(this.phase)) {
        Swiper() {
          ForEach(TranslationScenarios.getScenario(this.scenarioIndex).contexts, (variant: ContextVariant, index: number) => {
            ConfirmContextPanel({
              phase: this.phase,
              label: variant.label
            })
          }, (_variant: ContextVariant, index: number) => `context_${this.scenarioIndex}_${index}`)
        }
        .width('100%')
        .height(96)
        .loop(false)
        .indicator(true)
        .index(this.contextIndex)
        .duration(280)
        .curve(Curve.EaseOut)
        .margin({ top: Theme.SPACING_MD })
        .onChange((index: number) => {
          this.contextIndex = index;
          this.carouselIndex = 0;
        })
      } else {
        ConfirmContextPanel({ phase: this.phase })
          .margin({ top: Theme.SPACING_MD })
      }

      Blank()
        .layoutWeight(1)

      Column({ space: Theme.SPACING_MD }) {
        if (this.phase === 'ready') {
          Swiper() {
            ForEach(
              TranslationScenarios.getResponseVariants(this.scenarioIndex, this.contextIndex),
              (variant: ResponseVariant, index: number) => {
                ResponsePanel({
                  phase: this.phase,
                  english: variant.english,
                  chinese: variant.chinese,
                  phonetic: variant.phonetic,
                  toneLabel: variant.toneLabel
                })
              },
              (_variant: ResponseVariant, index: number) => `response_${this.scenarioIndex}_${this.contextIndex}_${index}`
            )
          }
          .width('100%')
          .height(200)
          .loop(false)
          .indicator(true)
          .index(this.carouselIndex)
          .duration(280)
          .curve(Curve.EaseOut)
          .onChange((index: number) => {
            this.carouselIndex = index;
          })
        } else {
          ResponsePanel({ phase: this.phase })
        }

        GestureFooter()
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .padding({
      top: Theme.SPACING_XL,
      left: Theme.SPACING_LG,
      right: Theme.SPACING_LG,
      bottom: Theme.SPACING_LG
    })
  }
}
