import { Theme } from '../common/Theme';
import { Trip } from '../common/TripStore';
import { MockData } from '../common/MockData';

@Component
export struct TripCard {
  trip: Trip = {
    id: '',
    origin: '',
    destination: '',
    purpose: '',
    languageFamiliarity: 3,
    customsFamiliarity: 3,
    travelConfidence: 3
  };
  onTap: () => void = () => {};

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Row({ space: Theme.SPACING_SM }) {
        Text('✈')
          .fontSize(22)

        Column({ space: Theme.SPACING_XS }) {
          Text(`${this.trip.origin} → ${this.trip.destination}`)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor(Theme.TEXT_PRIMARY)

          Text(this.trip.purpose)
            .fontSize(13)
            .fontColor(Theme.TEXT_SECONDARY)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')

      Text(`Language ${MockData.FAMILIARITY_LABELS[this.trip.languageFamiliarity - 1]} · ` +
        `Customs ${MockData.FAMILIARITY_LABELS[this.trip.customsFamiliarity - 1]}`)
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
        .width('100%')
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
    .onClick(() => {
      this.onTap();
    })
  }
}
