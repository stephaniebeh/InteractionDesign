import { Theme } from '../common/Theme';

interface InteractionRecord {
  id: string;
  location: string;
  context: string;
  interpretation: string;
  timestamp: string;
  accentColor: string;
}

@Entry
@Component
export struct History {
  private records: InteractionRecord[] = [
    {
      id: '1',
      location: 'Maxwell Hawker Centre',
      context: 'Uncle pointed at empty seat, said something fast in Hokkien',
      interpretation: 'He is offering you the seat — a friendly gesture, not a warning.',
      timestamp: 'Today, 12:34 PM',
      accentColor: '#00D4FF'
    },
    {
      id: '2',
      location: 'Taxi — Orchard Road',
      context: 'Driver asked "Which side?" while slowing near a junction',
      interpretation: 'He wants to know which drop-off point on this street, not which taxi lane.',
      timestamp: 'Yesterday, 6:12 PM',
      accentColor: '#A855F7'
    },
    {
      id: '3',
      location: 'Polyclinic — Registration',
      context: 'Staff said "Take queue number first" while gesturing at kiosk',
      interpretation: 'You must get a queue ticket at the kiosk before approaching the counter.',
      timestamp: 'Mon, 9:05 AM',
      accentColor: '#34D399'
    },
    {
      id: '4',
      location: 'Chinatown Complex',
      context: 'Vendor held up two fingers and nodded at menu board',
      interpretation: 'Confirming your order of two portions — waiting for your yes/no.',
      timestamp: 'Sun, 1:48 PM',
      accentColor: '#FBBF24'
    }
  ];

  @Builder
  InteractionCard(record: InteractionRecord) {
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

        Text(`${this.records.length} past interactions`)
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

      List({ space: Theme.SPACING_MD }) {
        ForEach(this.records, (record: InteractionRecord) => {
          ListItem() {
            this.InteractionCard(record)
          }
        }, (record: InteractionRecord) => record.id)
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_LG })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
  }
}
