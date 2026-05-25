import { Theme } from '../common/Theme';

@Component
export struct ReasoningCard {
  @Prop icon: string = '◎';
  @Prop title: string = '';
  @Prop description: string = '';
  @Prop glowBorder: boolean = true;
  @Prop stepLabel: string = '';
  @BuilderParam footer?: () => void;

  @State cardOpacity: number = 0;
  @State cardOffsetY: number = 28;

  aboutToAppear(): void {
    animateTo({ duration: 480, curve: Curve.FastOutSlowIn }, () => {
      this.cardOpacity = 1;
      this.cardOffsetY = 0;
    });
  }

  build() {
    Column({ space: Theme.SPACING_MD }) {
      Row({ space: Theme.SPACING_MD }) {
        Column() {
          Text(this.icon)
            .fontSize(22)
        }
        .width(44)
        .height(44)
        .justifyContent(FlexAlign.Center)
        .backgroundColor(Theme.ACCENT_GLOW)
        .borderRadius(Theme.RADIUS_MD)
        .border({ width: 1, color: Theme.ACCENT_DIM })

        Column({ space: Theme.SPACING_XS }) {
          if (this.stepLabel.length > 0) {
            Text(this.stepLabel)
              .fontSize(11)
              .fontColor(Theme.ACCENT_DIM)
              .fontWeight(FontWeight.Medium)
              .letterSpacing(0.5)
          }

          Text(this.title)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_PRIMARY)

          Text(this.description)
            .fontSize(13)
            .fontColor(Theme.TEXT_SECONDARY)
            .lineHeight(20)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
      .alignItems(VerticalAlign.Top)

      if (this.footer) {
        this.footer();
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_LG)
    .border({
      width: this.glowBorder ? 1.5 : 1,
      color: this.glowBorder ? Theme.ACCENT_DIM : Theme.BORDER
    })
    .shadow({
      radius: 16,
      color: this.glowBorder ? Theme.ACCENT_GLOW : '#00000000',
      offsetX: 0,
      offsetY: 4
    })
    .opacity(this.cardOpacity)
    .translate({ y: this.cardOffsetY })
  }
}
