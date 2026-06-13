/** Mock data aligned with Figma prototype screens. */
export interface ResponseVariant {
  english: string;
  chinese: string;
  phonetic: string;
  toneLabel: string;
}

export interface ContextVariant {
  label: string;
  explanation: string;
  contextualEnglish: string;
  responses: ResponseVariant[];
}

export class MockData {
  static readonly ORIGIN_COUNTRIES: string[] = ['Singapore', 'Malaysia', 'Others'];
  static readonly DESTINATION_COUNTRIES: string[] = ['China', 'South Korea', 'Japan', 'Others'];
  static readonly TRIP_PURPOSES: string[] = ['Holiday', 'Family Visit', 'Study', 'Business', 'Others'];
  static readonly APP_LANGUAGES: string[] = ['English', '中文', 'Bahasa Melayu', '日本語', '한국어', 'Others'];

  static readonly FAMILIARITY_LABELS: string[] = [
    'Not familiar',
    'Slightly unfamiliar',
    'Neutral',
    'Fairly familiar',
    'Very familiar'
  ];

  static readonly CONFIDENCE_LABELS: string[] = [
    'Not confident',
    'Slightly confident',
    'Neutral',
    'Fairly confident',
    'Very confident'
  ];

  static formatPurposeLabel(purpose: string): string {
    if (purpose === 'Others') {
      return 'Other Trip';
    }
    if (purpose.endsWith(' Trip')) {
      return purpose;
    }
    return `${purpose} Trip`;
  }

  static familiaritySummary(value: number): string {
    if (value <= 2) {
      return 'Not familiar';
    }
    if (value >= 4) {
      return 'Very familiar';
    }
    return 'Somewhat familiar';
  }

  static independenceSummary(value: number): string {
    if (value <= 2) {
      return 'Low';
    }
    if (value >= 4) {
      return 'High';
    }
    return 'Moderate';
  }
}
