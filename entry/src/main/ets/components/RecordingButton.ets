@Component
export struct RecordingButton {
  onSlideUp: () => void = () => {};
  @State dragOffset: number = 0;
  private readonly MAX_DRAG: number = -150;
  private readonly BUTTON_SIZE: number = 100;

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      Column() {
        Stack() {
          Circle({ width: this.BUTTON_SIZE, height: this.BUTTON_SIZE })
            .fill('#000000')
            .opacity(this.getButtonBlackFade())

          Image($r('app.media.redbutton'))
            .width(this.BUTTON_SIZE)
            .height(this.BUTTON_SIZE)
            .objectFit(ImageFit.Contain)
            .opacity(this.getButtonImageOpacity())
        }
        .width(this.BUTTON_SIZE)
        .height(this.BUTTON_SIZE)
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
      .alignItems(HorizontalAlign.Center)
      .padding({ bottom: 130 })
    }
    .width('100%')
    .height('100%')
  }

  private getDragProgress(): number {
    if (this.dragOffset >= 0) {
      return 0;
    }
    return Math.abs(this.dragOffset) / Math.abs(this.MAX_DRAG);
  }

  private getButtonBlackFade(): number {
    return Math.min(1, this.getDragProgress());
  }

  private getButtonImageOpacity(): number {
    return Math.max(0, 1 - this.getDragProgress());
  }
}
