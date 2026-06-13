import { Theme } from '../common/Theme';

@Component
export struct PrimaryButton {
  label: string = 'Continue';
  @Prop isEnabled: boolean = true;
  onTap: () => void = () => {};
  @State private isPressed: boolean = false;

  build() {
    if (this.isEnabled) {
      Button(this.label)
        .width('100%')
        .height(52)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_PRIMARY)
        .linearGradient(Theme.accentGradient(135))
        .borderRadius(Theme.RADIUS_MD)
        .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER_ACCENT })
        .opacity(this.isPressed ? 0.7 : 1.0)
        .scale({ x: this.isPressed ? 0.98 : 1.0, y: this.isPressed ? 0.98 : 1.0 })
        .animation({ duration: 150, curve: Curve.EaseOut })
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
    } else {
      Button(this.label)
        .width('100%')
        .height(52)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_MUTED)
        .backgroundColor(Theme.BG_ELEVATED)
        .borderRadius(Theme.RADIUS_MD)
        .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER_SUBTLE })
        .enabled(false)
    }
  }
}
