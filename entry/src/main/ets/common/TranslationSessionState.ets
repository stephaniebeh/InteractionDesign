import { MockData, ResponseVariant } from '../common/MockData';

/**
 * Live translation session phases:
 * listening → transcript (speaker only) → generating (response) → ready
 */
export type TranslationPhase = 'listening' | 'transcript' | 'generating' | 'ready';

export class TranslationSessionState {
  static speakerStatus(phase: TranslationPhase): string {
    return phase === 'listening' ? 'listening...' : '';
  }

  static speakerChinese(phase: TranslationPhase): string {
    return phase === 'listening' ? '' : MockData.SPEAKER_CHINESE;
  }

  static speakerEnglish(phase: TranslationPhase): string {
    if (phase === 'transcript' || phase === 'generating' || phase === 'ready') {
      return MockData.SPEAKER_ENGLISH;
    }
    return '';
  }

  static speakerToneTag(phase: TranslationPhase): string {
    if (phase === 'transcript' || phase === 'generating' || phase === 'ready') {
      return MockData.SPEAKER_TONE;
    }
    return '';
  }

  static speakerGenerating(phase: TranslationPhase): boolean {
    return false;
  }

  /** Response only shows activity after speaker transcription is done. */
  static responseStatus(phase: TranslationPhase): string {
    return phase === 'listening' ? 'listening...' : '';
  }

  static responseGenerating(phase: TranslationPhase): boolean {
    return phase === 'generating';
  }
}

/** Speaker listens before transcription appears. */
export const LISTENING_PHASE_MS: number = 5000;

/** Pause after transcription before response generation starts. */
export const TRANSCRIPT_WAIT_MS: number = 2000;

/** Response generating indicator duration before full response. */
export const GENERATING_PHASE_MS: number = 2500;

export function getResponseVariants(): ResponseVariant[] {
  return MockData.RESPONSE_VARIANTS;
}
