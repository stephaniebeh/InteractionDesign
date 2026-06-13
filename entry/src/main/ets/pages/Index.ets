import { Theme } from '../common/Theme';
import { ProfileStore } from '../common/ProfileStore';
import { InteractionStore } from '../common/InteractionStore';
import { Setup } from './Setup';
import { Home } from './Home';
import { History } from './History';
import { Settings } from './Settings';

@Entry
@Component
struct Index {
  @State showSetup: boolean = true;
  @State currentTabIndex: number = 0;

  aboutToAppear(): void {
    InteractionStore.init();
    this.showSetup = !ProfileStore.isSetupComplete();
  }

  private onSetupFinished(): void {
    this.showSetup = false;
  }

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
    if (this.showSetup) {
      Setup({ onFinished: (): void => this.onSetupFinished() })
    } else {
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
          Settings({ onRerunSetup: (): void => { this.showSetup = true; } })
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
}
