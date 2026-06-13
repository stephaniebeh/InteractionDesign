import { router } from '@kit.ArkUI';
import { TripStore } from './TripStore';

export class NavigationUtil {
  static getTripId(): string {
    const params = router.getParams() as Record<string, Object> | undefined;
    if (params && params['tripId']) {
      const tripId = `${params['tripId']}`;
      TripStore.setActiveTripId(tripId);
      return tripId;
    }
    return TripStore.getActiveTripId();
  }

  static goHome(): void {
    router.replaceUrl({ url: 'pages/HomePage' });
  }

  static goTranslationReady(tripId: string): void {
    TripStore.setActiveTripId(tripId);
    router.replaceUrl({
      url: 'pages/TranslationReadyPage',
      params: { tripId: tripId }
    });
  }

  static goTripHistory(tripId: string): void {
    TripStore.setActiveTripId(tripId);
    router.pushUrl({
      url: 'pages/TripHistoryPage',
      params: { tripId: tripId }
    });
  }
}
