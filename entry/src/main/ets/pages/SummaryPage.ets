import { Theme } from '../common/Theme';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { MockData } from '../common/MockData';
import { TripDraft, TripStore, TripInput } from '../common/TripStore';
import { NavigationUtil } from '../common/NavigationUtil';
import { PrimaryButton } from '../components/PrimaryButton';
import { WizardHeader } from '../components/FigmaLayout';

@Entry
@Component
struct SummaryPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'xxx';

  @Builder
  SummaryRow(label: string, value: string) {
    Row() {
      Text(`${label}:`)
        .fontSize(14)
        .fontColor(Theme.TEXT_MUTED)
        .width('40%')

      Text(value)
        .fontSize(14)
        .fontColor(Theme.TEXT_PRIMARY)
        .layoutWeight(1)
        .textAlign(TextAlign.End)
    }
    .width('100%')
  }

  private confirmTrip(): void {
    const tripInput: TripInput = {
      origin: TripDraft.origin,
      destination: TripDraft.destination,
      purpose: TripDraft.purpose,
      languageFamiliarity: TripDraft.languageFamiliarity,
      customsFamiliarity: TripDraft.customsFamiliarity,
      travelConfidence: TripDraft.travelConfidence
    };
    const trip = TripStore.addTrip(tripInput);
    TripDraft.reset();
    NavigationUtil.goTranslationReady(trip.id);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.DEFAULT)

      Column() {
        Column({ space: Theme.SPACING_LG }) {
          WizardHeader({ userName: this.userName })
        }
        .width('100%')
        .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })

        Column({ space: Theme.SPACING_MD }) {
          this.SummaryRow('From', TripDraft.origin)
          this.SummaryRow('To', TripDraft.destination)
          this.SummaryRow('Purpose', MockData.formatPurposeLabel(TripDraft.purpose))
          this.SummaryRow('Language', MockData.familiaritySummary(TripDraft.languageFamiliarity))
          this.SummaryRow('Customs', MockData.familiaritySummary(TripDraft.customsFamiliarity))
          this.SummaryRow('Independence', MockData.independenceSummary(TripDraft.travelConfidence))
        }
        .width('100%')
        .padding(Theme.SPACING_LG)
        .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, top: Theme.SPACING_LG })
        .backgroundColor(Theme.BG_CARD)
        .borderRadius(Theme.RADIUS_LG)
        .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })

        Blank()

        Column() {
          PrimaryButton({
            label: 'Confirm',
            onTap: (): void => {
              this.confirmTrip();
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
