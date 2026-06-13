import { Theme } from '../common/Theme';
import { FrostedGlass } from './FrostedGlass';

@Component
export struct OptionChip {
  label: string = '';
  selected: boolean = false;
  onSelect: () => void = () => {};

  build() {
    if (this.selected) {
      Button({ type: ButtonType.Normal }) {
        Text(this.label)
          .fontSize(13)
          .fontColor(Theme.TEXT_PRIMARY)
      }
      .height(38)
      .padding({ left: 16, right: 16 })
      .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
      .linearGradient(Theme.accentGradient(135))
      .borderRadius(Theme.RADIUS_FULL)
      .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER_ACCENT })
      .onClick(() => {
        this.onSelect();
      })
    } else {
      Button({ type: ButtonType.Normal }) {
        Text(this.label)
          .fontSize(13)
          .fontColor(Theme.TEXT_SECONDARY)
      }
      .height(38)
      .padding({ left: 16, right: 16 })
      .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
      .backgroundColor(FrostedGlass.BACKGROUND)
      .backdropBlur(FrostedGlass.BLUR_RADIUS)
      .borderRadius(Theme.RADIUS_FULL)
      .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
      .onClick(() => {
        this.onSelect();
      })
    }
  }
}

@Component
export struct GestureHints {
  build() {
    Column({ space: Theme.SPACING_XS }) {
      Text('Swipe down to close translation')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)

      Text('Swipe left for new response')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }
}

@Component
export struct ListeningAnimation {
  @State pulse: boolean = false;

  aboutToAppear(): void {
    this.pulse = true;
  }

  build() {
    Column({ space: Theme.SPACING_MD }) {
      Stack() {
        Circle({ width: 120, height: 120 })
          .fill(Theme.ACCENT_GLOW)
          .scale({ x: this.pulse ? 1.15 : 0.95, y: this.pulse ? 1.15 : 0.95 })
          .animation({ duration: 900, curve: Curve.EaseInOut, iterations: -1, playMode: PlayMode.Alternate })

        Circle({ width: 88, height: 88 })
          .fill(Theme.BG_CARD_SOLID)
          .stroke(Theme.ACCENT)
          .strokeWidth(2)

        Text('🎧')
          .fontSize(36)
      }

      Text('Listening…')
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.ACCENT)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }
}
