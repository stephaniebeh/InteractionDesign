import { Theme } from '../common/Theme';
import { InteractionStore, SavedInteraction } from '../common/InteractionStore';

@Component
export struct History {
  @State records: SavedInteraction[] = [];

  aboutToAppear(): void {
    this.loadRecords();
  }

  private loadRecords(): void {
    this.records = InteractionStore.getAll();
  }

  @Builder
  InteractionCard(record: SavedInteraction) {
    Column({ space: Theme.SPACING_MD }) {
      Row() {
        Column({ space: Theme.SPACING_XS }) {
          Text(record.location)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_PRIMARY)

          Text(record.timestamp)
            .fontSize(12)
            .fontColor(Theme.TEXT_MUTED)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Circle({ width: 10, height: 10 })
          .fill(record.accentColor)
      }
      .width('100%')

      Column({ space: Theme.SPACING_XS }) {
        Text('Heard')
          .fontSize(11)
          .fontColor(Theme.TEXT_MUTED)
          .fontWeight(FontWeight.Medium)

        Text(record.context)
          .fontSize(14)
          .fontColor(Theme.TEXT_SECONDARY)
          .lineHeight(20)
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Column({ space: Theme.SPACING_XS }) {
        Text('Agent read')
          .fontSize(11)
          .fontColor(Theme.ACCENT_DIM)
          .fontWeight(FontWeight.Medium)

        Text(record.interpretation)
          .fontSize(14)
          .fontColor(Theme.TEXT_PRIMARY)
          .lineHeight(20)
      }
      .width('100%')
      .padding(Theme.SPACING_MD)
      .backgroundColor(Theme.BG_ELEVATED)
      .borderRadius(Theme.RADIUS_MD)
      .alignItems(HorizontalAlign.Start)

      Column({ space: Theme.SPACING_XS }) {
        Text('Your response')
          .fontSize(11)
          .fontColor(Theme.ACCENT_DIM)
          .fontWeight(FontWeight.Medium)

        Text(record.action)
          .fontSize(14)
          .fontColor(Theme.TEXT_PRIMARY)
          .lineHeight(20)
      }
      .width('100%')
      .padding(Theme.SPACING_MD)
      .backgroundColor(Theme.BG_ELEVATED)
      .borderRadius(Theme.RADIUS_MD)
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: 1, color: Theme.BORDER })
  }

  build() {
    Column() {
      Column({ space: Theme.SPACING_XS }) {
        Text('History')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Theme.TEXT_PRIMARY)

        Text(`${this.records.length} saved interactions`)
          .fontSize(14)
          .fontColor(Theme.TEXT_SECONDARY)
      }
      .width('100%')
      .padding({
        top: Theme.SPACING_XL,
        left: Theme.SPACING_LG,
        right: Theme.SPACING_LG,
        bottom: Theme.SPACING_MD
      })
      .alignItems(HorizontalAlign.Start)

      if (this.records.length === 0) {
        Column({ space: Theme.SPACING_SM }) {
          Text('No interactions yet')
            .fontSize(16)
            .fontColor(Theme.TEXT_SECONDARY)

          Text('Complete an interaction on Home to see it here')
            .fontSize(13)
            .fontColor(Theme.TEXT_MUTED)
            .textAlign(TextAlign.Center)
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .width('100%')
        .padding(Theme.SPACING_LG)
      } else {
        List({ space: Theme.SPACING_MD }) {
          ForEach(this.records, (record: SavedInteraction) => {
            ListItem() {
              this.InteractionCard(record)
            }
          }, (record: SavedInteraction) => record.id)
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_LG })
        .scrollBar(BarState.Off)
        .onAppear(() => {
          this.loadRecords();
        })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
    .onAppear(() => {
      this.loadRecords();
    })
  }
}
