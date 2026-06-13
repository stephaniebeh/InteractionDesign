import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { Trip, TripStore } from '../common/TripStore';
import { NavigationUtil } from '../common/NavigationUtil';
import {
  GENERATING_PHASE_MS,
  LISTENING_PHASE_MS,
  TRANSCRIPT_WAIT_MS,
  TranslationPhase
} from '../common/TranslationSessionState';
import { TranslationSessionShell } from '../components/FigmaLayout';

@Entry
@Component
struct TranslationSessionPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'xxx';
  @State tripId: string = '';
  @State destination: string = '';
  @State phase: TranslationPhase = 'listening';
  @State carouselIndex: number = 0;
  private timerId: number = -1;

  aboutToAppear(): void {
    this.tripId = NavigationUtil.getTripId();
    const trip: Trip | undefined = TripStore.getById(this.tripId);
    this.destination = trip?.destination ?? 'Trip';
    this.phase = 'listening';
    this.carouselIndex = 0;
    this.startPhaseChain();
  }

  aboutToDisappear(): void {
    this.clearTimer();
  }

  private clearTimer(): void {
    if (this.timerId >= 0) {
      clearTimeout(this.timerId);
      this.timerId = -1;
    }
  }

  private scheduleNext(afterMs: number, next: TranslationPhase): void {
    this.clearTimer();
    this.timerId = setTimeout(() => {
      this.phase = next;
      if (next === 'transcript') {
        this.scheduleNext(TRANSCRIPT_WAIT_MS, 'generating');
      } else if (next === 'generating') {
        this.scheduleNext(GENERATING_PHASE_MS, 'ready');
      }
    }, afterMs);
  }

  private startPhaseChain(): void {
    this.scheduleNext(LISTENING_PHASE_MS, 'transcript');
  }

  private closeTranslation(): void {
    NavigationUtil.goTranslationReady(this.tripId);
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.ACTIVE)

      TranslationSessionShell({
        userName: this.userName,
        destination: this.destination,
        phase: this.phase,
        carouselIndex: $carouselIndex,
        onSwipeDown: (): void => {
          this.closeTranslation();
        }
      })
    }
    .width('100%')
    .height('100%')
  }
}
