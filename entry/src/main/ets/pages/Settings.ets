import { Theme } from '../common/Theme';
import { ProfileStore } from '../common/ProfileStore';

@Component
export struct Settings {
  @StorageLink(ProfileStore.VISITING) visitingLocation: string = '';
  @StorageLink(ProfileStore.ORIGIN) originCountry: string = '';
  @StorageLink(ProfileStore.DURATION) visitDuration: string = '';
  @StorageLink(ProfileStore.LOCAL_LANGUAGE) localLanguage: string = '';
  @StorageLink(ProfileStore.FAMILIARITY) placeFamiliarity: number = 2;
  @StorageLink(ProfileStore.LANGUAGE) languageFamiliarity: number = 2;
  @State memoryEnabled: boolean = true;
  @State hapticFeedback: boolean = true;
  onRerunSetup: () => void = () => {};

  private placeFamiliarityLabels: string[] = [
    'Very unfamiliar', 'Somewhat unfamiliar', 'Neutral', 'Somewhat familiar', 'Very familiar'
  ];

  private languageProficiencyLabels: string[] = [
    'Beginner', 'Below average', 'Conversational', 'Advanced', 'Fluent'
  ];

  @Builder
  SettingsSection(title: string) {
    Text(title)
      .fontSize(12)
      .fontWeight(FontWeight.Medium)
      .fontColor(Theme.TEXT_MUTED)
      .letterSpacing(1)
      .width('100%')
      .padding({ left: Theme.SPACING_LG, bottom: Theme.SPACING_SM, top: Theme.SPACING_LG })
  }

  @Builder
  ProfileRow(label: string, value: string) {
    Row() {
      Text(label)
        .fontSize(14)
        .fontColor(Theme.TEXT_MUTED)
        .layoutWeight(1)

      Text(value)
        .fontSize(14)
        .fontColor(Theme.ACCENT)
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
  }

  build() {
    Column() {
      Column({ space: Theme.SPACING_XS }) {
        Text('Settings')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Theme.TEXT_PRIMARY)

        Text('Your profile & preferences')
          .fontSize(14)
          .fontColor(Theme.TEXT_SECONDARY)
      }
      .width('100%')
      .padding({
        top: Theme.SPACING_XL,
        left: Theme.SPACING_LG,
        right: Theme.SPACING_LG,
        bottom: Theme.SPACING_MD
      })
      .alignItems(HorizontalAlign.Start)

      Scroll() {
        Column() {
          this.SettingsSection('YOUR PROFILE')

          Column() {
            this.ProfileRow('Visiting', this.visitingLocation || '—')
            Divider().color(Theme.DIVIDER).strokeWidth(1)
            this.ProfileRow('From', this.originCountry || '—')
            Divider().color(Theme.DIVIDER).strokeWidth(1)
            this.ProfileRow('Duration', this.visitDuration || '—')
            Divider().color(Theme.DIVIDER).strokeWidth(1)
            this.ProfileRow('Local language', this.localLanguage || '—')
            Divider().color(Theme.DIVIDER).strokeWidth(1)
            this.ProfileRow('Place familiarity', this.placeFamiliarityLabels[this.placeFamiliarity - 1])
            Divider().color(Theme.DIVIDER).strokeWidth(1)
            this.ProfileRow('Language proficiency', this.languageProficiencyLabels[this.languageFamiliarity - 1])
          }
          .borderRadius(Theme.RADIUS_LG)
          .clip(true)
          .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })

          Button('Re-run setup')
            .width('100%')
            .height(44)
            .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG, top: Theme.SPACING_MD })
            .fontColor(Theme.ACCENT)
            .backgroundColor(Theme.BG_ELEVATED)
            .borderRadius(Theme.RADIUS_MD)
            .onClick(() => {
              ProfileStore.resetSetup();
              this.onRerunSetup();
            })

          this.SettingsSection('AGENT')

          Row() {
            Column({ space: Theme.SPACING_XS }) {
              Text('Memory')
                .fontSize(16)
                .fontColor(Theme.TEXT_PRIMARY)

              Text('Store confirmed interactions (prototype)')
                .fontSize(12)
                .fontColor(Theme.TEXT_MUTED)
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Toggle({ type: ToggleType.Switch, isOn: this.memoryEnabled })
              .selectedColor(Theme.ACCENT)
              .onChange(() => {
                this.memoryEnabled = !this.memoryEnabled;
              })
          }
          .width('100%')
          .padding(Theme.SPACING_LG)
          .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })
          .backgroundColor(Theme.BG_CARD)
          .borderRadius(Theme.RADIUS_LG)

          Column({ space: Theme.SPACING_SM }) {
            Text('Context Agent')
              .fontSize(13)
              .fontColor(Theme.TEXT_MUTED)

            Text('UI/UX prototype · v0.2')
              .fontSize(12)
              .fontColor(Theme.TEXT_MUTED)
          }
          .width('100%')
          .padding(Theme.SPACING_XL)
          .alignItems(HorizontalAlign.Center)
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.BG_PRIMARY)
  }
}
