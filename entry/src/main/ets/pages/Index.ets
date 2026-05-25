import { Theme } from '../common/Theme';
import { Home } from './Home';
import { History } from './History';
import { Settings } from './Settings';

@Entry
@Component
struct Index {
  @State currentTabIndex: number = 0;

  @Builder
  TabItem(title: string, index: number, icon: string) {
    Column({ space: Theme.SPACING_XS }) {
      Text(icon)
        .fontSize(20)
        .opacity(this.currentTabIndex === index ? 1 : 0.5)

      Text(title)
        .fontSize(11)
        .fontWeight(this.currentTabIndex === index ? FontWeight.Medium : FontWeight.Normal)
        .fontColor(this.currentTabIndex === index ? Theme.ACCENT : Theme.TEXT_MUTED)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Tabs({ barPosition: BarPosition.End, index: this.currentTabIndex }) {
      TabContent() {
        Home()
      }
      .tabBar(this.TabItem('Home', 0, '⌂'))

      TabContent() {
        History()
      }
      .tabBar(this.TabItem('History', 1, '◷'))

      TabContent() {
        Settings()
      }
      .tabBar(this.TabItem('Settings', 2, '⚙'))
    }
    .width('100%')
    .height('100%')
    .barHeight(64)
    .barBackgroundColor(Theme.BG_SURFACE)
    .barMode(BarMode.Fixed)
    .animationDuration(200)
    .onChange((index: number) => {
      this.currentTabIndex = index;
    })
  }
}
