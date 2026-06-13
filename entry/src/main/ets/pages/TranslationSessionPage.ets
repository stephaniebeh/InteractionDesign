import { router } from '@kit.ArkUI';
import { AppBackgroundLayer, BackgroundType } from '../components/AppBackground';
import { Trip, TripStore } from '../common/TripStore';
import { NavigationUtil } from '../common/NavigationUtil';
import { SessionLogStore } from '../common/SessionLogStore';
import { TranslationScenarios } from '../common/TranslationScenarios';
import {
  GENERATING_PHASE_MS,
  LISTENING_PHASE_MS,
  TRANSCRIPT_WAIT_MS,
  TranslationPhase,
  TranslationSessionState
} from '../common/TranslationSessionState';
import { TranslationSessionShell } from '../components/FigmaLayout';

@Entry
@Component
struct TranslationSessionPage {
  @StorageLink(TripStore.USER_NAME) userName: string = 'Sam';
  @State tripId: string = '';
  @State destination: string = '';
  @State scenarioIndex: number = 0;
  @State phase: TranslationPhase = 'listening';
  @State carouselIndex: number = 0;
  @State contextIndex: number = 0;
  private timerId: number = -1;
  private sessionSaved: boolean = false;

  aboutToAppear(): void {
    this.tripId = NavigationUtil.getTripId();
    if (this.tripId.length > 0) {
      TripStore.setActiveTripId(this.tripId);
    }
    const trip: Trip | undefined = TripStore.getById(this.tripId);
    this.destination = trip?.destination ?? '';
    this.scenarioIndex = TranslationScenarios.getDefaultIndex();
    this.resetSessionState();
    this.startPhaseChain();
  }

  aboutToDisappear(): void {
    this.clearTimer();
    this.saveSessionIfComplete();
  }

  private resetSessionState(): void {
    this.phase = 'listening';
    this.carouselIndex = 0;
    this.contextIndex = 0;
    this.sessionSaved = false;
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

  private cycleScenario(): void {
    this.clearTimer();
    this.scenarioIndex = TranslationScenarios.nextIndex(this.scenarioIndex);
    this.resetSessionState();
    this.startPhaseChain();
  }

  private saveSessionIfComplete(): void {
    if (this.sessionSaved || !TranslationSessionState.isSessionSaveable(this.phase) || this.tripId.length === 0) {
      return;
    }
    this.sessionSaved = true;
    SessionLogStore.save(
      SessionLogStore.createFromSession(this.tripId, this.scenarioIndex, this.contextIndex, this.carouselIndex)
    );
  }

  private closeTranslation(): void {
    this.saveSessionIfComplete();
    if (this.tripId.length > 0) {
      TripStore.setActiveTripId(this.tripId);
    }
    router.back();
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      AppBackgroundLayer(BackgroundType.ACTIVE)

      TranslationSessionShell({
        userName: this.userName,
        destination: this.destination,
        scenarioIndex: this.scenarioIndex,
        phase: this.phase,
        carouselIndex: $carouselIndex,
        contextIndex: $contextIndex,
        onTitleTap: (): void => {
          this.cycleScenario();
        }
      })
    }
    .width('100%')
    .height('100%')
    .parallelGesture(
      PanGesture({ direction: PanDirection.Vertical, distance: 1 })
        .onActionEnd((event: GestureEvent) => {
          if (event.offsetY > 80) {
            this.closeTranslation();
          }
        })
    )
  }
}
