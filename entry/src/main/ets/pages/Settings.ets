import { Theme } from '../common/Theme';

@Entry
@Component
export struct Settings {
  @State memoryEnabled: boolean = true;
  @State hapticFeedback: boolean = true;
  @State ambientListening: boolean = false;
  @State selectedLanguage: string = 'English';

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
  ToggleRow(label: string, description: string, isOn: boolean, onToggle: () => void) {
    Row() {
      Column({ space: Theme.SPACING_XS }) {
        Text(label)
          .fontSize(16)
          .fontColor(Theme.TEXT_PRIMARY)

        Text(description)
          .fontSize(12)
          .fontColor(Theme.TEXT_MUTED)
          .lineHeight(18)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Toggle({ type: ToggleType.Switch, isOn: isOn })
        .selectedColor(Theme.ACCENT)
        .switchPointColor(Theme.TEXT_PRIMARY)
        .onChange(() => {
          onToggle();
        })
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
  }

  @Builder
  LanguageRow() {
    Row() {
      Column({ space: Theme.SPACING_XS }) {
        Text('Language preference')
          .fontSize(16)
          .fontColor(Theme.TEXT_PRIMARY)

        Text('Agent explanations & UI language')
          .fontSize(12)
          .fontColor(Theme.TEXT_MUTED)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Row({ space: Theme.SPACING_SM }) {
        Text(this.selectedLanguage)
          .fontSize(14)
          .fontColor(Theme.ACCENT)

        Text('›')
          .fontSize(18)
          .fontColor(Theme.TEXT_MUTED)
      }
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(Theme.BG_CARD)
    .onClick(() => {
      const languages = ['English', '中文', 'Bahasa Melayu', 'தமிழ்'];
      const currentIndex = languages.indexOf(this.selectedLanguage);
      this.selectedLanguage = languages[(currentIndex + 1) % languages.length];
    })
  }

  build() {
    Column() {
      Column({ space: Theme.SPACING_XS }) {
        Text('Settings')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Theme.TEXT_PRIMARY)

        Text('Prototype preferences')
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
          this.SettingsSection('AGENT')

          Column() {
            this.ToggleRow(
              'Memory',
              'Remember past interactions for context (prototype only)',
              this.memoryEnabled,
              () => { this.memoryEnabled = !this.memoryEnabled; }
            )

            Divider()
              .color(Theme.DIVIDER)
              .strokeWidth(1)

            this.ToggleRow(
              'Ambient listening',
              'Simulate passive context awareness',
              this.ambientListening,
              () => { this.ambientListening = !this.ambientListening; }
            )
          }
          .borderRadius(Theme.RADIUS_LG)
          .clip(true)
          .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })

          this.SettingsSection('EXPERIENCE')

          Column() {
            this.LanguageRow()

            Divider()
              .color(Theme.DIVIDER)
              .strokeWidth(1)

            this.ToggleRow(
              'Haptic feedback',
              'Vibrate on capture & interpretation events',
              this.hapticFeedback,
              () => { this.hapticFeedback = !this.hapticFeedback; }
            )
          }
          .borderRadius(Theme.RADIUS_LG)
          .clip(true)
          .margin({ left: Theme.SPACING_LG, right: Theme.SPACING_LG })

          Column({ space: Theme.SPACING_SM }) {
            Text('Social Context Agent')
              .fontSize(13)
              .fontColor(Theme.TEXT_MUTED)

            Text('UI/UX prototype · v0.1')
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
