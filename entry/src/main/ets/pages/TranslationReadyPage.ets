import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { Trip, TripStore } from '../common/TripStore';
import { NavigationUtil } from '../common/NavigationUtil';
import { RecordingButton } from '../components/RecordingButton';
import { TripSessionHeader } from '../components/FigmaLayout';

@Entry
@Component
struct TranslationReadyPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'xxx';
  @State tripId: string = '';
  @State trip: Trip | undefined = undefined;

  aboutToAppear(): void {
    this.tripId = NavigationUtil.getTripId();
    this.trip = TripStore.getById(this.tripId);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.IDLE)

      Column() {
        TripSessionHeader({
          userName: this.userName,
          destination: this.trip?.destination ?? 'Trip',
          showBack: true,
          onBack: (): void => {
            NavigationUtil.goHome();
          }
        })
          .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Blank()

        RecordingButton({
          onSlideUp: (): void => {
            router.pushUrl({
              url: 'pages/TranslationSessionPage',
              params: { tripId: this.tripId }
            });
          }
        })

        Blank()
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}
