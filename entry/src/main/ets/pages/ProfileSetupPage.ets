import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { MockData } from '../common/MockData';
import { TripStore } from '../common/TripStore';
import { FrostedGlass } from '../components/FrostedGlass';
import { PrimaryButton } from '../components/PrimaryButton';
import { ListOptionButton } from '../components/FigmaLayout';

@Entry
@Component
struct ProfileSetupPage {
  @State name: string = 'Sam';
  @State selectedLanguage: string = 'English';

  aboutToAppear(): void {
    if (TripStore.isProfileSetupComplete()) {
      router.replaceUrl({ url: 'pages/HomePage' });
      return;
    }
    this.name = TripStore.getUserName();
    this.selectedLanguage = TripStore.getUserLanguage();
  }

  private continueToWelcome(): void {
    TripStore.saveProfile(this.name, this.selectedLanguage);
    router.replaceUrl({ url: 'pages/HomePage' });
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Column() {
        Column({ space: Theme.SPACING_SM }) {
          Text('Before we begin')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor(Theme.TEXT_PRIMARY)
            .width('100%')
            .textAlign(TextAlign.Center)

          Text('Tell us your name and preferred language')
            .fontSize(15)
            .fontColor(Theme.TEXT_SECONDARY)
            .width('100%')
            .textAlign(TextAlign.Center)
        }
        .width('100%')
        .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Scroll() {
          Column({ space: Theme.SPACING_LG }) {
            Column({ space: Theme.SPACING_SM }) {
              Text('Your name')
                .fontSize(14)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              TextInput({ text: this.name, placeholder: 'Sam' })
                .width('100%')
                .height(52)
                .fontSize(16)
                .fontColor(Theme.TEXT_PRIMARY)
                .placeholderColor(Theme.TEXT_MUTED)
                .backgroundColor(FrostedGlass.BACKGROUND)
                .borderRadius(Theme.RADIUS_MD)
                .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
                .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })
                .onChange((value: string) => {
                  this.name = value;
                })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)

            Column({ space: Theme.SPACING_SM }) {
              Text('Language')
                .fontSize(14)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              ForEach(MockData.APP_LANGUAGES, (option: string) => {
                ListOptionButton({
                  label: option,
                  selected: this.selectedLanguage === option,
                  onSelect: (): void => {
                    this.selectedLanguage = option;
                  }
                })
              }, (option: string) => option)
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
          }
          .width('100%')
          .padding(Theme.SPACING_LG)
        }
        .layoutWeight(1)

        Column() {
          PrimaryButton({
            label: 'Continue',
            isEnabled: this.name.trim().length > 0 && this.selectedLanguage.length > 0,
            onTap: (): void => {
              this.continueToWelcome();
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
