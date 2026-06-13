import { TranslationScenarios } from './TranslationScenarios';

export interface TranslationLogEntry {
  id: string;
  tripId: string;
  timestamp: string;
  speakerChinese: string;
  speakerEnglish: string;
  speakerTone: string;
  contextLabel: string;
  contextExplanation: string;
  interactionSummary: string;
  responseEnglish: string;
  responseChinese: string;
  responsePhonetic: string;
  responseTone: string;
}

/** Persistent translation session logs, scoped by trip. */
export class SessionLogStore {
  static readonly KEY: string = 'translationSessionLogs';

  private static initialized: boolean = false;

  static init(): void {
    if (SessionLogStore.initialized) {
      return;
    }
    PersistentStorage.persistProp(SessionLogStore.KEY, '[]');
    SessionLogStore.initialized = true;
  }

  static getAll(): TranslationLogEntry[] {
    const raw = AppStorage.get<string>(SessionLogStore.KEY);
    if (!raw || raw.length === 0) {
      return [];
    }
    try {
      return JSON.parse(raw) as TranslationLogEntry[];
    } catch (_e) {
      return [];
    }
  }

  static getForTrip(tripId: string): TranslationLogEntry[] {
    return SessionLogStore.getAll().filter((entry: TranslationLogEntry) => entry.tripId === tripId);
  }

  static countForTrip(tripId: string): number {
    return SessionLogStore.getForTrip(tripId).length;
  }

  static save(entry: TranslationLogEntry): void {
    const records = SessionLogStore.getAll();
    records.unshift(entry);
    AppStorage.setOrCreate<string>(SessionLogStore.KEY, JSON.stringify(records));
  }

  static deleteForTrip(tripId: string): void {
    const records = SessionLogStore.getAll().filter((entry: TranslationLogEntry) => entry.tripId !== tripId);
    AppStorage.setOrCreate<string>(SessionLogStore.KEY, JSON.stringify(records));
  }

  static formatTimestamp(): string {
    const now = new Date();
    const hours = now.getHours();
    const minutes = now.getMinutes();
    const minStr = minutes < 10 ? `0${minutes}` : `${minutes}`;
    const ampm = hours >= 12 ? 'PM' : 'AM';
    const h12 = hours % 12 || 12;
    return `Today, ${h12}:${minStr} ${ampm}`;
  }

  static createFromSession(
    tripId: string,
    scenarioIndex: number,
    contextIndex: number,
    responseIndex: number
  ): TranslationLogEntry {
    const scenario = TranslationScenarios.getScenario(scenarioIndex);
    const context = TranslationScenarios.getContextVariant(scenarioIndex, contextIndex);
    const response = TranslationScenarios.getResponseVariant(scenarioIndex, contextIndex, responseIndex);
    const interactionSummary =
      `The speaker said "${scenario.speakerChinese}" — literally "${scenario.speakerEnglish}". ` +
      `${scenario.speakerNote} ` +
      `In the "${context.label}" context, it means: "${context.contextualEnglish}". ` +
      `Your suggested reply was "${response.english}" (${response.chinese}).`;

    return {
      id: `${Date.now()}`,
      tripId: tripId,
      timestamp: SessionLogStore.formatTimestamp(),
      speakerChinese: scenario.speakerChinese,
      speakerEnglish: context.contextualEnglish,
      speakerTone: scenario.speakerNote,
      contextLabel: context.label,
      contextExplanation: context.explanation,
      interactionSummary: interactionSummary,
      responseEnglish: response.english,
      responseChinese: response.chinese,
      responsePhonetic: response.phonetic,
      responseTone: response.toneLabel
    };
  }
}

SessionLogStore.init();
