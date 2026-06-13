import { ResponseVariant } from '../common/MockData';
import { TranslationScenario, TranslationScenarios } from '../common/TranslationScenarios';

/**
 * listening → transcript (speaker text) → generating (response loading) → ready
 */
export type TranslationPhase = 'listening' | 'transcript' | 'generating' | 'ready';

export class TranslationSessionState {
  static speakerStatus(phase: TranslationPhase): string {
    return phase === 'listening' ? 'listening...' : '';
  }

  static speakerChinese(phase: TranslationPhase, scenario: TranslationScenario): string {
    if (phase === 'transcript' || phase === 'generating' || phase === 'ready') {
      return scenario.speakerChinese;
    }
    return '';
  }

  static speakerEnglish(
    phase: TranslationPhase,
    scenarioIndex: number,
    contextIndex: number
  ): string {
    if (phase === 'transcript' || phase === 'generating' || phase === 'ready') {
      if (TranslationSessionState.showContextSwiper(phase)) {
        return TranslationScenarios.getContextVariant(scenarioIndex, contextIndex).contextualEnglish;
      }
      return TranslationScenarios.getScenario(scenarioIndex).speakerEnglish;
    }
    return '';
  }

  static speakerNote(phase: TranslationPhase, scenario: TranslationScenario): string {
    if (phase === 'transcript' || phase === 'generating' || phase === 'ready') {
      return scenario.speakerNote;
    }
    return '';
  }

  static responseStatus(phase: TranslationPhase): string {
    if (phase === 'generating') {
      return 'loading...';
    }
    return '';
  }

  static isMicActive(phase: TranslationPhase): boolean {
    return phase === 'listening';
  }

  static contextStatus(_phase: TranslationPhase): string {
    return '';
  }

  static showContextSwiper(phase: TranslationPhase): boolean {
    return phase === 'transcript' || phase === 'generating' || phase === 'ready';
  }

  static isSessionSaveable(phase: TranslationPhase): boolean {
    return phase === 'transcript' || phase === 'generating' || phase === 'ready';
  }
}

export const LISTENING_PHASE_MS: number = 5000;
export const TRANSCRIPT_WAIT_MS: number = 2000;
export const GENERATING_PHASE_MS: number = 2500;

export function getResponseVariants(scenarioIndex: number, contextIndex: number): ResponseVariant[] {
  return TranslationScenarios.getResponseVariants(scenarioIndex, contextIndex);
}
