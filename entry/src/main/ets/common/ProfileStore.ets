/** Persistent user profile from onboarding setup. */
export class ProfileStore {
  static readonly VISITING: string = 'visitingLocation';
  static readonly ORIGIN: string = 'originCountry';
  static readonly DURATION: string = 'visitDuration';
  static readonly LOCAL_LANGUAGE: string = 'localLanguage';
  static readonly FAMILIARITY: string = 'placeFamiliarity';
  static readonly LANGUAGE: string = 'languageFamiliarity';
  static readonly SETUP_DONE: string = 'setupComplete';
  static readonly SETUP_VERSION: string = 'setupVersion';
  static readonly CURRENT_SETUP_VERSION: number = 3;

  private static initialized: boolean = false;

  static init(): void {
    if (ProfileStore.initialized) {
      return;
    }
    PersistentStorage.persistProp(ProfileStore.SETUP_VERSION, 0);
    PersistentStorage.persistProp(ProfileStore.VISITING, '');
    PersistentStorage.persistProp(ProfileStore.ORIGIN, '');
    PersistentStorage.persistProp(ProfileStore.DURATION, '');
    PersistentStorage.persistProp(ProfileStore.LOCAL_LANGUAGE, '');
    PersistentStorage.persistProp(ProfileStore.FAMILIARITY, 2);
    PersistentStorage.persistProp(ProfileStore.LANGUAGE, 2);
    PersistentStorage.persistProp(ProfileStore.SETUP_DONE, false);
    ProfileStore.initialized = true;
  }

  static isSetupComplete(): boolean {
    const version = AppStorage.get<number>(ProfileStore.SETUP_VERSION) ?? 0;
    if (version !== ProfileStore.CURRENT_SETUP_VERSION) {
      return false;
    }
    const done = AppStorage.get<boolean>(ProfileStore.SETUP_DONE) ?? false;
    const visiting = AppStorage.get<string>(ProfileStore.VISITING) ?? '';
    return done === true && visiting.length > 0;
  }

  static completeSetup(
    visiting: string,
    origin: string,
    visitDuration: string,
    localLanguage: string,
    placeFamiliarity: number,
    languageFamiliarity: number
  ): void {
    AppStorage.setOrCreate(ProfileStore.VISITING, visiting);
    AppStorage.setOrCreate(ProfileStore.ORIGIN, origin);
    AppStorage.setOrCreate(ProfileStore.DURATION, visitDuration);
    AppStorage.setOrCreate(ProfileStore.LOCAL_LANGUAGE, localLanguage);
    AppStorage.setOrCreate(ProfileStore.FAMILIARITY, placeFamiliarity);
    AppStorage.setOrCreate(ProfileStore.LANGUAGE, languageFamiliarity);
    AppStorage.setOrCreate(ProfileStore.SETUP_VERSION, ProfileStore.CURRENT_SETUP_VERSION);
    AppStorage.setOrCreate(ProfileStore.SETUP_DONE, true);
  }

  static resetSetup(): void {
    AppStorage.setOrCreate(ProfileStore.SETUP_VERSION, 0);
    AppStorage.setOrCreate(ProfileStore.VISITING, '');
    AppStorage.setOrCreate(ProfileStore.ORIGIN, '');
    AppStorage.setOrCreate(ProfileStore.DURATION, '');
    AppStorage.setOrCreate(ProfileStore.LOCAL_LANGUAGE, '');
    AppStorage.setOrCreate(ProfileStore.FAMILIARITY, 2);
    AppStorage.setOrCreate(ProfileStore.LANGUAGE, 2);
    AppStorage.setOrCreate(ProfileStore.SETUP_DONE, false);
  }
}

ProfileStore.init();
