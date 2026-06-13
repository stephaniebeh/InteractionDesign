import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { MockData } from '../common/MockData';
import { TripDraft, TripStore } from '../common/TripStore';
import { PrimaryButton } from '../components/PrimaryButton';
import { ListOptionButton, WizardHeader } from '../components/FigmaLayout';

@Entry
@Component
struct PurposePage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'xxx';
  @State selected: string = '';

  aboutToAppear(): void {
    if (TripDraft.purpose.length > 0) {
      this.selected = TripDraft.purpose;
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
            Text('What is the purpose of your trip?')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .fontColor(Theme.TEXT_PRIMARY)
              .width('100%')
              .textAlign(TextAlign.Center)
              .margin({ bottom: Theme.SPACING_MD })

            ForEach(MockData.TRIP_PURPOSES, (option: string) => {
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
              TripDraft.purpose = this.selected;
              router.pushUrl({ url: 'pages/AssessmentPage' });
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
