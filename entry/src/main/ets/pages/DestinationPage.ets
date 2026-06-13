import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { MockData } from '../common/MockData';
import { TripDraft, TripStore } from '../common/TripStore';
import { PrimaryButton } from '../components/PrimaryButton';
import { ListOptionButton, WizardHeader } from '../components/FigmaLayout';

@Entry
@Component
struct DestinationPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State selected: string = '';

  aboutToAppear(): void {
    if (TripDraft.destination.length > 0) {
      this.selected = TripDraft.destination;
    }
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Column() {
        Column() {
          WizardHeader({ userName: this.userName })
        }
        .width('100%')
        .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Scroll() {
          Column() {
            Text('Which country are you traveling to?')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .fontColor(Theme.TEXT_PRIMARY)
              .width('100%')
              .textAlign(TextAlign.Center)
              .margin({ bottom: Theme.SPACING_MD })

            ForEach(MockData.DESTINATION_COUNTRIES, (option: string) => {
              ListOptionButton({
                label: option,
                selected: this.selected === option,
                onSelect: (): void => {
                  this.selected = option;
                }
              })
            }, (option: string) => option)
          }
          .width('100%')
          .padding(Theme.SPACING_LG)
        }
        .layoutWeight(1)

        Column() {
          PrimaryButton({
            label: 'Continue',
            isEnabled: this.selected.length > 0,
            onTap: (): void => {
              TripDraft.destination = this.selected;
              router.pushUrl({ url: 'pages/PurposePage' });
            }
          })
        }
        .width('100%')
        .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_XL })
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}
