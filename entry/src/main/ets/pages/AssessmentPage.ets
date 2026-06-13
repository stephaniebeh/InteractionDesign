import { router } from '@kit.ArkUI';
import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { MockData } from '../common/MockData';
import { TripDraft, TripStore } from '../common/TripStore';
import { PrimaryButton } from '../components/PrimaryButton';
import { SliderQuestion } from '../components/SliderQuestion';
import { WizardHeader } from '../components/FigmaLayout';

@Entry
@Component
struct AssessmentPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State languageFamiliarity: number = TripDraft.languageFamiliarity;
  @State customsFamiliarity: number = TripDraft.customsFamiliarity;
  @State travelConfidence: number = TripDraft.travelConfidence;

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Column() {
        Column({ space: Theme.SPACING_LG }) {
          WizardHeader({ userName: this.userName })
        }
        .width('100%')
        .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Scroll() {
          Column({ space: Theme.SPACING_LG }) {
            SliderQuestion({
              question: 'How familiar are you with the local language?',
              value: $languageFamiliarity,
              leftLabel: 'Not Familiar',
              rightLabel: 'Very Familiar'
            })

            SliderQuestion({
              question: 'How familiar are you with the local customs?',
              value: $customsFamiliarity,
              leftLabel: 'Not Familiar',
              rightLabel: 'Very Familiar'
            })

            SliderQuestion({
              question: 'How confident are you traveling independently?',
              value: $travelConfidence,
              leftLabel: 'Not Confident',
              rightLabel: 'Very Confident',
              valueLabels: MockData.CONFIDENCE_LABELS
            })
          }
          .width('100%')
          .padding(Theme.SPACING_LG)
        }
        .layoutWeight(1)

        Column() {
          PrimaryButton({
            label: 'Next',
            onTap: (): void => {
              TripDraft.languageFamiliarity = this.languageFamiliarity;
              TripDraft.customsFamiliarity = this.customsFamiliarity;
              TripDraft.travelConfidence = this.travelConfidence;
              router.pushUrl({ url: 'pages/SummaryPage' });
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
