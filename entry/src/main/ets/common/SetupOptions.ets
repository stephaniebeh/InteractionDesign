/** Shared setup option lists — defaults are prototype presets, all options remain selectable. */
export class SetupOptions {
  static readonly DEFAULT_VISITING: string = 'China';
  static readonly DEFAULT_ORIGIN: string = 'Singapore';
  static readonly DEFAULT_DURATION: string = '6 months';
  static readonly DEFAULT_LOCAL_LANGUAGE: string = 'Mandarin (Chinese)';
  static readonly DEFAULT_PLACE_FAMILIARITY: number = 2;
  static readonly DEFAULT_LANGUAGE_PROFICIENCY: number = 2;

  static readonly visitingCountries: string[] = [
    'China', 'Japan', 'South Korea', 'Singapore', 'Malaysia', 'Thailand',
    'Vietnam', 'Indonesia', 'India', 'United Arab Emirates', 'United Kingdom',
    'United States', 'France', 'Germany', 'Brazil', 'Mexico', 'Other'
  ];

  static readonly originCountries: string[] = [
    'Singapore', 'China', 'United States', 'United Kingdom', 'India',
    'Australia', 'Japan', 'South Korea', 'Malaysia', 'Philippines',
    'Indonesia', 'France', 'Germany', 'Brazil', 'Nigeria', 'Canada', 'Other'
  ];

  static readonly visitDurations: string[] = [
    '2 weeks', '1 month', '3 months', '6 months', '1 year', 'Long-term / living abroad'
  ];

  static readonly localLanguages: string[] = [
    'Mandarin (Chinese)', 'Cantonese', 'Japanese', 'Korean', 'Thai',
    'Vietnamese', 'Malay', 'Indonesian', 'Hindi', 'Tamil', 'Arabic',
    'French', 'German', 'Spanish', 'Portuguese', 'English', 'Tagalog', 'Other'
  ];

  static readonly placeFamiliarityLabels: string[] = [
    'Very unfamiliar', 'Somewhat unfamiliar', 'Neutral', 'Somewhat familiar', 'Very familiar'
  ];

  static readonly languageProficiencyLabels: string[] = [
    'Beginner', 'Below average', 'Conversational', 'Advanced', 'Fluent'
  ];

  /** Suggested languages per visiting country — user can still pick any language. */
  static getSuggestedLanguages(visiting: string): string[] {
    switch (visiting) {
      case 'China':
        return ['Mandarin (Chinese)', 'Cantonese', 'English'];
      case 'Japan':
        return ['Japanese', 'English'];
      case 'South Korea':
        return ['Korean', 'English'];
      case 'Singapore':
        return ['English', 'Mandarin (Chinese)', 'Malay', 'Tamil'];
      case 'Malaysia':
        return ['Malay', 'Mandarin (Chinese)', 'English', 'Tamil'];
      case 'Thailand':
        return ['Thai', 'English'];
      case 'Vietnam':
        return ['Vietnamese', 'English'];
      case 'Indonesia':
        return ['Indonesian', 'English'];
      case 'India':
        return ['Hindi', 'Tamil', 'English'];
      case 'United Arab Emirates':
        return ['Arabic', 'English'];
      case 'France':
        return ['French', 'English'];
      case 'Germany':
        return ['German', 'English'];
      case 'Brazil':
        return ['Portuguese', 'Spanish', 'English'];
      case 'Mexico':
        return ['Spanish', 'English'];
      default:
        return ['English', 'Mandarin (Chinese)', 'Spanish', 'French'];
    }
  }
}
