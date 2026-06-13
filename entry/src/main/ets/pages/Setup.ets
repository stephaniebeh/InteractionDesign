import { Theme } from '../common/Theme';
import { ProfileStore } from '../common/ProfileStore';
import { SetupOptions } from '../common/SetupOptions';

const SETUP_STEP_COUNT: number = 6;

@Component
export struct Setup {
  @State setupStep: number = 0;
  @State visiting: string = SetupOptions.DEFAULT_VISITING;
  @State origin: string = SetupOptions.DEFAULT_ORIGIN;
  @State visitDuration: string = SetupOptions.DEFAULT_DURATION;
  @State localLanguage: string = SetupOptions.DEFAULT_LOCAL_LANGUAGE;
  @State placeFamiliarity: number = SetupOptions.DEFAULT_PLACE_FAMILIARITY;
  @State languageFamiliarity: number = SetupOptions.DEFAULT_LANGUAGE_PROFICIENCY;
  onFinished: () => void = () => {};

  private finishSetup(): void {
    ProfileStore.completeSetup(
      this.visiting,
      this.origin.length > 0 ? this.origin : 'Other',
      this.visitDuration,
      this.localLanguage.length > 0 ? this.localLanguage : 'Other',
      this.placeFamiliarity,
      this.languageFamiliarity
    );
    this.onFinished();
  }

  @Builder
  StepDots() {
    Row({ space: Theme.SPACING_SM }) {
      ForEach([0, 1, 2, 3, 4, 5], (step: number) => {
        Circle({ width: 8, height: 8 })
          .fill(this.setupStep >= step ? Theme.ACCENT : Theme.BORDER)
      }, (step: number) => step.toString())
    }
  }

  @Builder
  VisitingChip(option: string) {
    Button({ type: ButtonType.Normal }) {
      Text(option)
        .fontSize(13)
        .fontColor(this.visiting === option ? Theme.BG_PRIMARY : Theme.TEXT_SECONDARY)
    }
    .height(36)
    .padding({ left: 14, right: 14 })
    .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
    .backgroundColor(this.visiting === option ? Theme.ACCENT : Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_FULL)
    .border({ width: 1, color: this.visiting === option ? Theme.ACCENT : Theme.BORDER })
    .onClick(() => {
      this.visiting = option;
    })
  }

  @Builder
  OriginChip(option: string) {
    Button({ type: ButtonType.Normal }) {
      Text(option)
        .fontSize(13)
        .fontColor(this.origin === option ? Theme.BG_PRIMARY : Theme.TEXT_SECONDARY)
    }
    .height(36)
    .padding({ left: 14, right: 14 })
    .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
    .backgroundColor(this.origin === option ? Theme.ACCENT : Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_FULL)
    .border({ width: 1, color: this.origin === option ? Theme.ACCENT : Theme.BORDER })
    .onClick(() => {
      this.origin = option;
    })
  }

  @Builder
  DurationChip(option: string) {
    Button({ type: ButtonType.Normal }) {
      Text(option)
        .fontSize(13)
        .fontColor(this.visitDuration === option ? Theme.BG_PRIMARY : Theme.TEXT_SECONDARY)
    }
    .height(36)
    .padding({ left: 14, right: 14 })
    .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
    .backgroundColor(this.visitDuration === option ? Theme.ACCENT : Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_FULL)
    .border({ width: 1, color: this.visitDuration === option ? Theme.ACCENT : Theme.BORDER })
    .onClick(() => {
      this.visitDuration = option;
    })
  }

  @Builder
  LanguageChip(option: string) {
    Button({ type: ButtonType.Normal }) {
      Text(option)
        .fontSize(13)
        .fontColor(this.localLanguage === option ? Theme.BG_PRIMARY : Theme.TEXT_SECONDARY)
    }
    .height(36)
    .padding({ left: 14, right: 14 })
    .margin({ right: Theme.SPACING_SM, bottom: Theme.SPACING_SM })
    .backgroundColor(this.localLanguage === option ? Theme.ACCENT : Theme.BG_ELEVATED)
    .borderRadius(Theme.RADIUS_FULL)
    .border({ width: 1, color: this.localLanguage === option ? Theme.ACCENT : Theme.BORDER })
    .onClick(() => {
      this.localLanguage = option;
    })
  }

  @Builder
  SummaryCard() {
    Column({ space: Theme.SPACING_XS }) {
      Text('Summary')
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)

      Text(`${this.origin} → ${this.visiting} · ${this.visitDuration}`)
        .fontSize(13)
        .fontColor(Theme.TEXT_SECONDARY)

      Text(`Language: ${this.localLanguage} · ${SetupOptions.languageProficiencyLabels[this.languageFamiliarity - 1]}`)
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)

      Text(`Place familiarity: ${SetupOptions.placeFamiliarityLabels[this.placeFamiliarity - 1]}`)
        .fontSize(12)
        .fontColor(Theme.TEXT_MUTED)
    }
    .width('100%')
    .padding(Theme.SPACING_MD)
    .backgroundColor(Theme.BG_CARD)
    .borderRadius(Theme.RADIUS_MD)
    .alignItems(HorizontalAlign.Start)
  }

  build() {
    Column() {
      Column({ space: Theme.SPACING_SM }) {
        Text('Context Agent')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Theme.TEXT_PRIMARY)

        Text('Tap any option to change it — defaults are just a starting point')
          .fontSize(14)
          .fontColor(Theme.TEXT_SECONDARY)
          .lineHeight(20)
      }
      .width('100%')
      .padding({ top: Theme.SPACING_XL, left: Theme.SPACING_LG, right: Theme.SPACING_LG })
      .alignItems(HorizontalAlign.Start)

      this.StepDots()

      Scroll() {
        Column({ space: Theme.SPACING_LG }) {
          if (this.setupStep === 0) {
            Column({ space: Theme.SPACING_MD }) {
              Text('Where are you visiting?')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text('Tap a country or region')
                .fontSize(13)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              Text(`Selected: ${this.visiting}`)
                .fontSize(12)
                .fontColor(Theme.ACCENT)
                .width('100%')

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(SetupOptions.visitingCountries, (option: string) => {
                  this.VisitingChip(option)
                }, (option: string) => option)
              }
            }
            .alignItems(HorizontalAlign.Start)
          }

          if (this.setupStep === 1) {
            Column({ space: Theme.SPACING_MD }) {
              Text('Where do you come from?')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text('Tap your home country')
                .fontSize(13)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              Text(`Selected: ${this.origin}`)
                .fontSize(12)
                .fontColor(Theme.ACCENT)
                .width('100%')

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(SetupOptions.originCountries, (option: string) => {
                  this.OriginChip(option)
                }, (option: string) => option)
              }
            }
            .alignItems(HorizontalAlign.Start)
          }

          if (this.setupStep === 2) {
            Column({ space: Theme.SPACING_MD }) {
              Text('How long is your visit?')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text('Tap a duration')
                .fontSize(13)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              Text(`Selected: ${this.visitDuration}`)
                .fontSize(12)
                .fontColor(Theme.ACCENT)
                .width('100%')

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(SetupOptions.visitDurations, (option: string) => {
                  this.DurationChip(option)
                }, (option: string) => option)
              }
            }
            .alignItems(HorizontalAlign.Start)
          }

          if (this.setupStep === 3) {
            Column({ space: Theme.SPACING_MD }) {
              Text('Which local language do you need help with?')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text(`Suggested for ${this.visiting} — or pick any language below`)
                .fontSize(13)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')

              Text(`Selected: ${this.localLanguage}`)
                .fontSize(12)
                .fontColor(Theme.ACCENT)
                .width('100%')

              Text('Suggested')
                .fontSize(11)
                .fontColor(Theme.ACCENT_DIM)
                .width('100%')

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(SetupOptions.getSuggestedLanguages(this.visiting), (option: string) => {
                  this.LanguageChip(option)
                }, (option: string) => `suggested_${option}`)
              }

              Text('All languages')
                .fontSize(11)
                .fontColor(Theme.TEXT_MUTED)
                .width('100%')
                .margin({ top: Theme.SPACING_SM })

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(SetupOptions.localLanguages, (option: string) => {
                  this.LanguageChip(option)
                }, (option: string) => option)
              }
            }
            .alignItems(HorizontalAlign.Start)
          }

          if (this.setupStep === 4) {
            Column({ space: Theme.SPACING_MD }) {
              Text('How familiar are you with this place?')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text(SetupOptions.placeFamiliarityLabels[this.placeFamiliarity - 1])
                .fontSize(14)
                .fontColor(Theme.ACCENT)

              Slider({
                value: this.placeFamiliarity,
                min: 1,
                max: 5,
                step: 1
              })
                .blockColor(Theme.ACCENT)
                .trackColor(Theme.BG_ELEVATED)
                .selectedColor(Theme.ACCENT_DIM)
                .onChange((value: number) => {
                  this.placeFamiliarity = Math.round(value);
                })
            }
            .alignItems(HorizontalAlign.Start)
          }

          if (this.setupStep === 5) {
            Column({ space: Theme.SPACING_MD }) {
              Text(`How proficient are you in ${this.localLanguage}?`)
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor(Theme.TEXT_PRIMARY)
                .width('100%')

              Text(SetupOptions.languageProficiencyLabels[this.languageFamiliarity - 1])
                .fontSize(14)
                .fontColor(Theme.ACCENT)

              Slider({
                value: this.languageFamiliarity,
                min: 1,
                max: 5,
                step: 1
              })
                .blockColor(Theme.ACCENT)
                .trackColor(Theme.BG_ELEVATED)
                .selectedColor(Theme.ACCENT_DIM)
                .onChange((value: number) => {
                  this.languageFamiliarity = Math.round(value);
                })

              this.SummaryCard()
            }
            .alignItems(HorizontalAlign.Start)
          }
        }
        .width('100%')
        .padding(Theme.SPACING_LG)
      }
      .layoutWeight(1)

      Row({ space: Theme.SPACING_MD }) {
        if (this.setupStep > 0) {
          Button('Back')
            .layoutWeight(1)
            .height(48)
            .fontColor(Theme.ACCENT)
            .backgroundColor(Theme.BG_ELEVATED)
            .borderRadius(Theme.RADIUS_MD)
            .onClick(() => {
              this.setupStep -= 1;
            })
        }

        Button(this.setupStep === SETUP_STEP_COUNT - 1 ? 'Start agent' : 'Continue')
          .layoutWeight(1)
          .height(48)
          .fontColor(Theme.BG_PRIMARY)
          .backgroundColor(Theme.ACCENT)
          .borderRadius(Theme.RADIUS_MD)
          .onClick(() => {
            if (this.setupStep < SETUP_STEP_COUNT - 1) {
              this.setupStep += 1;
            } else {
              this.finishSetup();
            }
          })
      }
      .width('100%')
      .padding({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, bottom: Theme.SPACING_XL })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
  }
}
