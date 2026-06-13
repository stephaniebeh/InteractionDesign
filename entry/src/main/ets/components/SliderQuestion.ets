import { Theme } from '../common/Theme';
import { MockData } from '../common/MockData';
import { FrostedGlass } from './FrostedGlass';

@Component
export struct SliderQuestion {
  question: string = '';
  @Link value: number;
  leftLabel: string = 'Not familiar';
  rightLabel: string = 'Very familiar';
  valueLabels: string[] = MockData.FAMILIARITY_LABELS;

  build() {
    Column({ space: Theme.SPACING_SM }) {
      Text(this.question)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor(Theme.TEXT_PRIMARY)
        .width('100%')

      Text(this.valueLabels[this.value - 1])
        .fontSize(13)
        .fontColor(Theme.ACCENT)
        .width('100%')

      Slider({
        value: this.value,
        min: 1,
        max: 5,
        step: 1
      })
        .blockColor(Theme.ACCENT)
        .trackColor(Theme.BG_ELEVATED)
        .selectedColor(Theme.ACCENT_DIM)
        .onChange((next: number) => {
          this.value = Math.round(next);
        })

      Row() {
        Text(this.leftLabel)
          .fontSize(11)
          .fontColor(Theme.TEXT_MUTED)
          .layoutWeight(1)

        Text(this.rightLabel)
          .fontSize(11)
          .fontColor(Theme.TEXT_MUTED)
          .textAlign(TextAlign.End)
          .layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
    .padding(Theme.SPACING_LG)
    .backgroundColor(FrostedGlass.BACKGROUND)
    .backdropBlur(FrostedGlass.BLUR_RADIUS)
    .borderRadius(Theme.RADIUS_LG)
    .border({ width: Theme.BORDER_WIDTH, color: Theme.BORDER })
  }
}
