import { Theme } from '../common/Theme';

@Component
export struct TranscriptCard {
  title: string = 'Live transcript';
  transcript: string = '';
  isLive: boolean = false;

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Row({ space: Theme.SPACING_SM }) {
        Text('📝')
          .fontSize(16)

        Text(this.title)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(Theme.TEXT_PRIMARY)
          .layoutWeight(1)

        if (this.isLive) {
          Text('LIVE')
            .fontSize(10)
            .fontWeight(FontWeight.Bold)
            .fontColor(Theme.ACCENT)
        }
      }
      .width('100%')

      Text(this.transcript.length > 0 ? this.transcript : 'Waiting for speech…')
        .fontSize(14)
        .fontColor(this.transcript.length > 0 ? Theme.TEXT_SECONDARY : Theme.TEXT_MUTED)
        .lineHeight(22)
        .width('100%')
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_LG)
    .border({
      width: Theme.BORDER_WIDTH,
      color: this.isLive ? Theme.BORDER_ACCENT : Theme.BORDER
    })
  }
}
