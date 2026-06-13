import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { NavigationUtil } from '../common/NavigationUtil';
import { SessionLogStore, TranslationLogEntry } from '../common/SessionLogStore';
import { Trip, TripStore } from '../common/TripStore';
import { SessionLogCard, TripSessionHeader } from '../components/FigmaLayout';

@Entry
@Component
struct TripHistoryPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State tripId: string = '';
  @State destination: string = '';
  @State records: TranslationLogEntry[] = [];

  aboutToAppear(): void {
    this.loadHistory();
  }

  onPageShow(): void {
    this.loadHistory();
  }

  private loadHistory(): void {
    this.tripId = NavigationUtil.getTripId();
    const trip: Trip | undefined = TripStore.getById(this.tripId);
    this.destination = trip?.destination ?? '';
    this.records = SessionLogStore.getForTrip(this.tripId);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Column() {
        TripSessionHeader({
          userName: this.userName,
          destination: this.destination,
          showBack: true,
          onBack: (): void => {
            router.back();
          }
        })
          .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Column({ space: Theme.SPACING_XS }) {
          Text('Translation log')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor(Theme.TEXT_PRIMARY)
            .width('100%')

          Text(`${this.records.length} session${this.records.length === 1 ? '' : 's'} recorded`)
            .fontSize(14)
            .fontColor(Theme.TEXT_SECONDARY)
            .width('100%')
        }
        .width('100%')
        .padding({
          top: Theme.SPACING_MD,
          left: Theme.SPACING_LG,
          right: Theme.SPACING_LG,
          bottom: Theme.SPACING_SM
        })
        .alignItems(HorizontalAlign.Start)

        if (this.records.length === 0) {
          Column({ space: Theme.SPACING_SM }) {
            Text('No sessions yet')
              .fontSize(16)
              .fontColor(Theme.TEXT_SECONDARY)

            Text('Complete a translation session, then return here to review what was said and why.')
              .fontSize(13)
              .fontColor(Theme.TEXT_MUTED)
              .textAlign(TextAlign.Center)
              .lineHeight(20)
          }
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
          .width('100%')
          .padding(Theme.SPACING_LG)
        } else {
          List({ space: Theme.SPACING_MD }) {
            ForEach(this.records, (record: TranslationLogEntry) => {
              ListItem() {
                SessionLogCard({ entry: record })
              }
            }, (record: TranslationLogEntry) => record.id)
          }
          .width('100%')
          .layoutWeight(1)
          .padding({
            left: Theme.SPACING_LG,
            right: Theme.SPACING_LG,
            bottom: Theme.SPACING_LG
          })
          .scrollBar(BarState.Off)
        }
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}
