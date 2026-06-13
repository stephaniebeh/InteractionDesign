/** Background image types for different screen states. */
export enum BackgroundType {
  DEFAULT = 0,  // defaultbg.png - most screens
  IDLE = 1,     // idlebg.png - screen with red recording button
  ACTIVE = 2    // activebg.png - mic active, responses loading
}

/** Vertical shift (vp) for activebg — centers the sound wave on screen. */
const ACTIVE_BG_Y_SHIFT: number = -380;

/** Full-screen background image fitted to the device. */
@Builder
export function AppBackgroundLayer(type: BackgroundType = BackgroundType.DEFAULT) {
  if (type === BackgroundType.IDLE) {
    Image($r('app.media.idlebg'))
      .width('100%')
      .height('100%')
      .objectFit(ImageFit.Cover)
  } else if (type === BackgroundType.ACTIVE) {
    Stack({ alignContent: Alignment.TopStart }) {
      Image($r('app.media.activebg'))
        .width('100%')
        .height('145%')
        .objectFit(ImageFit.Cover)
        .translate({ x: 0, y: ACTIVE_BG_Y_SHIFT })
    }
    .width('100%')
    .height('100%')
    .clip(true)
  } else {
    Image($r('app.media.defaultbg'))
      .width('100%')
      .height('100%')
      .objectFit(ImageFit.Cover)
  }
}
