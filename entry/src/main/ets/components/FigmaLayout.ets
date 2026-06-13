import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { TripStore } from '../common/TripStore';
import { MockData, ResponseVariant } from '../common/MockData';
import { TranslationPhase, TranslationSessionState } from '../common/TranslationSessionState';
import { FrostedGlass } from './FrostedGlass';

/** Shared top bar — centered title with white '<' back control when enabled. */
@Component
export struct ScreenHeaderBar {
  title: string = '';
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };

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

  build() {
    ScreenHeaderBar({
      title: `${this.userName}'s ${this.destination} Trip`,
      showBack: this.showBack,
      onBack: this.onBack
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

/** Speaker card — Figma screens 8–12. */
@Component
export struct SpeakerPanel {
  statusText: string = 'listening...';
  chinese: string = '';
  english: string = '';
  toneTag: string = '';
  showGenerating: boolean = false;

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Speaker')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')

      if (this.statusText.length > 0 && this.chinese.length === 0 && this.english.length === 0 &&
        !this.showGenerating) {
        Text(this.statusText)
          .fontSize(15)
          .fontColor(Theme.ACCENT)
          .width('100%')
      }

      if (this.chinese.length > 0) {
        Text(this.chinese)
          .fontSize(17)
          .fontColor(Theme.TEXT_PRIMARY)
          .width('100%')
          .lineHeight(26)
      }

      if (this.showGenerating && this.chinese.length > 0 && this.english.length === 0) {
        Text('generating...')
          .fontSize(13)
          .fontColor(Theme.TEXT_MUTED)
          .width('100%')
      }

      if (this.english.length > 0) {
        Text(this.english)
          .fontSize(15)
          .fontColor(Theme.TEXT_SECONDARY)
          .width('100%')
          .lineHeight(22)
      }

      if (this.toneTag.length > 0) {
        Text(this.toneTag)
          .fontSize(12)
          .fontColor(Theme.ACCENT)
          .width('100%')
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

/** Response card — Figma screens 8–12. */
@Component
export struct ResponsePanel {
  statusText: string = 'listening...';
  english: string = '';
  chinese: string = '';
  phonetic: string = '';
  toneTag: string = '';
  showGenerating: boolean = false;

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text('Response')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')

      if (this.statusText.length > 0 && this.english.length === 0 && this.chinese.length === 0 &&
        !this.showGenerating) {
        Text(this.statusText)
          .fontSize(15)
          .fontColor(Theme.ACCENT)
          .width('100%')
      }

      if (this.showGenerating && this.english.length === 0) {
        Text('generating...')
          .fontSize(13)
          .fontColor(Theme.TEXT_MUTED)
          .width('100%')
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

      if (this.toneTag.length > 0) {
        Text(this.toneTag)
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

/** Swipe hint footer from Figma. */
@Component
export struct GestureFooter {
  build() {
    Column({ space: Theme.SPACING_XS }) {
      Text('swipe down to close translation')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')
        .textAlign(TextAlign.Center)

      Text('swipe left or right on response for new tone')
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
  @Prop phase: TranslationPhase = 'listening';
  showBack: boolean = true;
  onBack: () => void = (): void => {
    router.back();
  };
  @Link carouselIndex: number;
  onSwipeDown: () => void = () => {};

  build() {
    Column() {
      TripSessionHeader({
        userName: this.userName,
        destination: this.destination,
        showBack: this.showBack,
        onBack: this.onBack
      })

      SpeakerPanel({
        statusText: TranslationSessionState.speakerStatus(this.phase),
        chinese: TranslationSessionState.speakerChinese(this.phase),
        english: TranslationSessionState.speakerEnglish(this.phase),
        toneTag: TranslationSessionState.speakerToneTag(this.phase),
        showGenerating: TranslationSessionState.speakerGenerating(this.phase)
      })
        .margin({ top: Theme.SPACING_MD })

      Blank()
        .layoutWeight(1)

      Column({ space: Theme.SPACING_MD }) {
        SetToneBar()

        if (this.phase === 'ready') {
          Swiper() {
            ForEach(MockData.RESPONSE_VARIANTS, (variant: ResponseVariant, index: number) => {
              ResponsePanel({
                statusText: '',
                english: variant.english,
                chinese: variant.chinese,
                phonetic: variant.phonetic,
                toneTag: variant.toneLabel,
                showGenerating: false
              })
            }, (_variant: ResponseVariant, index: number) => `response_${index}`)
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
          ResponsePanel({
            statusText: TranslationSessionState.responseStatus(this.phase),
            english: '',
            chinese: '',
            phonetic: '',
            toneTag: '',
            showGenerating: TranslationSessionState.responseGenerating(this.phase)
          })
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
    .gesture(
      PanGesture({ direction: PanDirection.Vertical })
        .onActionEnd((event: GestureEvent) => {
          if (event.offsetY > 80) {
            this.onSwipeDown();
          }
        })
    )
  }
}
