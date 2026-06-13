import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { Trip, TripStore } from '../common/TripStore';
import { NavigationUtil } from '../common/NavigationUtil';
import { SessionLogStore } from '../common/SessionLogStore';
import { RecordingButton } from '../components/RecordingButton';
import { SessionHistoryBar, TripSessionHeader } from '../components/FigmaLayout';

@Entry
@Component
struct TranslationReadyPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State tripId: string = '';
  @State trip: Trip | undefined = undefined;
  @State sessionCount: number = 0;

  aboutToAppear(): void {
    this.refreshPage();
  }

  onPageShow(): void {
    this.refreshPage();
  }

  private refreshPage(): void {
    this.tripId = NavigationUtil.getTripId();
    if (this.tripId.length > 0) {
      TripStore.setActiveTripId(this.tripId);
    }
    this.trip = TripStore.getById(this.tripId);
    this.sessionCount = SessionLogStore.countForTrip(this.tripId);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.IDLE)

      Column() {
        TripSessionHeader({
          userName: this.userName,
          destination: this.trip?.destination ?? '',
          showBack: true,
          onBack: (): void => {
            NavigationUtil.goHome();
          }
        })
          .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        SessionHistoryBar({
          tripId: this.tripId,
          sessionCount: this.sessionCount
        })
          .padding({
            top: Theme.SPACING_MD,
            left: Theme.SPACING_LG,
            right: Theme.SPACING_LG
          })

        Blank()
          .layoutWeight(1)

        RecordingButton({
          onSlideUp: (): void => {
            if (this.tripId.length > 0) {
              TripStore.setActiveTripId(this.tripId);
            }
            router.pushUrl({
              url: 'pages/TranslationSessionPage',
              params: { tripId: this.tripId }
            });
          }
        })
          .width('100%')
          .height(230)
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}
