import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { Trip, TripDraft, TripStore } from '../common/TripStore';
import { MockData } from '../common/MockData';
import { AddTripCard, HomeTripTile } from '../components/FigmaLayout';

@Entry
@Component
struct HomePage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State trips: Trip[] = [];

  aboutToAppear(): void {
    this.refreshTrips();
  }

  onPageShow(): void {
    this.refreshTrips();
  }

  private refreshTrips(): void {
    this.trips = TripStore.getAll();
  }

  private startAddTrip(): void {
    TripDraft.reset();
    router.pushUrl({ url: 'pages/CountryOriginPage' });
  }

  private openTrip(trip: Trip): void {
    TripStore.setActiveTripId(trip.id);
    router.pushUrl({
      url: 'pages/TranslationReadyPage',
      params: { tripId: trip.id }
    });
  }

  private deleteTrip(trip: Trip): void {
    TripStore.deleteTrip(trip.id);
    this.refreshTrips();
  }

  build() {
    Stack({ alignContent: Alignment.Center }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Scroll() {
        Column({ space: Theme.SPACING_XL }) {
          Column({ space: Theme.SPACING_SM }) {
            Text('Welcome')
              .fontSize(32)
              .fontWeight(FontWeight.Bold)
              .fontColor(Theme.TEXT_PRIMARY)
              .textAlign(TextAlign.Center)

            Text(this.userName)
              .fontSize(20)
              .fontColor(Theme.TEXT_PRIMARY)
              .textAlign(TextAlign.Center)

            Text('Ready to embark on a new journey?')
              .fontSize(15)
              .fontColor(Theme.TEXT_SECONDARY)
              .textAlign(TextAlign.Center)
              .margin({ top: Theme.SPACING_SM })
          }
          .width('100%')
          .alignItems(HorizontalAlign.Center)

          if (this.trips.length > 0) {
            Column({ space: Theme.SPACING_MD }) {
              ForEach(this.trips, (trip: Trip) => {
                HomeTripTile({
                  destination: trip.destination,
                  purposeLabel: MockData.formatPurposeLabel(trip.purpose),
                  onTap: (): void => {
                    this.openTrip(trip);
                  },
                  onDelete: (): void => {
                    this.deleteTrip(trip);
                  }
                })
              }, (trip: Trip) => trip.id)
            }
            .width('80%')
            .constraintSize({ maxWidth: 320 })
          }

          AddTripCard({
            onTap: (): void => {
              this.startAddTrip();
            }
          })
        }
        .width('100%')
        .constraintSize({ minHeight: '100%' })
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .padding({
          left: Theme.SPACING_LG,
          right: Theme.SPACING_LG,
          top: Theme.SPACING_XL,
          bottom: Theme.SPACING_XL
        })
      }
      .width('100%')
      .height('100%')
      .scrollBar(BarState.Off)
      .edgeEffect(EdgeEffect.Spring)
    }
    .width('100%')
    .height('100%')
  }
}
