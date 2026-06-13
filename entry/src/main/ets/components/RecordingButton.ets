import { Theme } from '../common/Theme';

@Component
export struct RecordingButton {
  onSlideUp: () => void = () => {};
  @State dragOffset: number = 0;
  // Maximum drag distance for full fade effect
  private readonly MAX_DRAG: number = -150;

  build() {
    Stack() {
      // Black overlay that fades in as user drags up
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('#000000')
        .opacity(this.getOverlayOpacity())

      // Red recording button
      Column() {
        Image($r('app.media.redbutton'))
          .width(100)
          .height(100)
          .objectFit(ImageFit.Contain)
          .opacity(this.getButtonOpacity())
          .offset({ y: this.dragOffset })
          .gesture(
            PanGesture({ direction: PanDirection.Up })
              .onActionUpdate((event: GestureEvent) => {
                this.dragOffset = Math.max(this.MAX_DRAG, Math.min(0, event.offsetY));
              })
              .onActionEnd((event: GestureEvent) => {
                this.dragOffset = 0;
                if (event.offsetY < -60) {
                  this.onSlideUp();
                }
              })
          )
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.End)
      .alignItems(HorizontalAlign.Center)
      .padding({ bottom: 130 })
    }
    .width('100%')
    .height('100%')
  }

  // Calculate overlay opacity (0 to 0.85 based on drag distance)
  private getOverlayOpacity(): number {
    if (this.dragOffset >= 0) {
      return 0;
    }
    const progress = Math.abs(this.dragOffset) / Math.abs(this.MAX_DRAG);
    return Math.min(0.85, progress * 0.85);
  }

  // Calculate button opacity (1 to 0.3 based on drag distance)
  private getButtonOpacity(): number {
    if (this.dragOffset >= 0) {
      return 1;
    }
    const progress = Math.abs(this.dragOffset) / Math.abs(this.MAX_DRAG);
    return Math.max(0.3, 1 - progress * 0.7);
  }
}
