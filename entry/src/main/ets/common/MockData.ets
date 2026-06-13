/** Mock data aligned with Figma prototype screens. */
export interface ResponseVariant {
  english: string;
  chinese: string;
  phonetic: string;
  toneLabel: string;
}

export class MockData {
  static readonly ORIGIN_COUNTRIES: string[] = ['Singapore', 'Malaysia', 'Others'];
  static readonly DESTINATION_COUNTRIES: string[] = ['China', 'South Korea', 'Japan', 'Others'];
  static readonly TRIP_PURPOSES: string[] = ['Holiday', 'Family Visit', 'Study', 'Business', 'Others'];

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

  static readonly SPEAKER_CHINESE: string = '请问 你是从哪个国家来的?';
  static readonly SPEAKER_ENGLISH: string = 'May I ask which country you\'re from?';
  static readonly SPEAKER_TONE: string = 'Polite Tone , Small Talk';

  static readonly RESPONSE_VARIANTS: ResponseVariant[] = [
    {
      english: 'I am from Singapore',
      chinese: '我是从新加坡来的',
      phonetic: 'wo shi xin jia po lai de',
      toneLabel: 'Polite and Casual Tone'
    },
    {
      english: 'Singapore',
      chinese: '新加坡',
      phonetic: 'xin jia po lai',
      toneLabel: 'Very Casual Tone'
    }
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

  static getResponseVariant(index: number): ResponseVariant {
    const variants = MockData.RESPONSE_VARIANTS;
    const safeIndex = Math.max(0, Math.min(index, variants.length - 1));
    return variants[safeIndex];
  }
}
