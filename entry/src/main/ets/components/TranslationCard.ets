import { Theme } from '../common/Theme';

@Component
export struct TranslationCard {
  title: string = 'Translation';
  translation: string = '';
  toneLabel: string = '';
  isLoading: boolean = false;

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Row({ space: Theme.SPACING_SM }) {
        Text('🌐')
          .fontSize(16)

        Text(this.title)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.TEXT_PRIMARY)
          .layoutWeight(1)

        if (this.toneLabel.length > 0) {
          Text(this.toneLabel)
            .fontSize(11)
            .fontColor(Theme.ACCENT)
        }
      }
      .width('100%')

      if (this.isLoading) {
        Row({ space: Theme.SPACING_SM }) {
          LoadingProgress()
            .width(20)
            .height(20)
            .color(Theme.ACCENT)

          Text('Generating response…')
            .fontSize(14)
            .fontColor(Theme.TEXT_MUTED)
        }
        .width('100%')
        .padding({ top: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
      } else {
        Text(this.translation.length > 0 ? this.translation : 'Translation will appear here')
          .fontSize(15)
          .fontColor(this.translation.length > 0 ? Theme.TEXT_PRIMARY : Theme.TEXT_MUTED)
          .lineHeight(24)
          .width('100%')
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER_ACCENT })
  }
}
