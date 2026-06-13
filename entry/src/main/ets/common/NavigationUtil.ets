import { router } from '@kit.ArkUI';

export class NavigationUtil {
  static getTripId(): string {
    const params = router.getParams() as Record<string, Object> | undefined;
    if (params && params['tripId']) {
      return `${params['tripId']}`;
    }
    return '';
  }

  static goHome(): void {
    router.replaceUrl({ url: 'pages/HomePage' });
  }

  static goTranslationReady(tripId: string): void {
    router.replaceUrl({
      url: 'pages/TranslationReadyPage',
      params: { tripId: tripId }
    });
  }
}
