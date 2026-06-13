/** Trip model and in-memory draft for the add-trip wizard. */
export interface Trip {
  id: string;
  origin: string;
  destination: string;
  purpose: string;
  languageFamiliarity: number;
  customsFamiliarity: number;
  travelConfidence: number;
}

/** Trip data without id (for creating new trips). */
export interface TripInput {
  origin: string;
  destination: string;
  purpose: string;
  languageFamiliarity: number;
  customsFamiliarity: number;
  travelConfidence: number;
}

export class TripDraft {
  static origin: string = '';
  static destination: string = '';
  static purpose: string = '';
  static languageFamiliarity: number = 1;
  static customsFamiliarity: number = 1;
  static travelConfidence: number = 1;

  static reset(): void {
    TripDraft.origin = '';
    TripDraft.destination = '';
    TripDraft.purpose = '';
    TripDraft.languageFamiliarity = 1;
    TripDraft.customsFamiliarity = 1;
    TripDraft.travelConfidence = 1;
  }
}

export class TripStore {
  static readonly USER_NAME: string = 'userName';
  static readonly TRIPS_KEY: string = 'savedTrips';

  private static initialized: boolean = false;

  static init(): void {
    if (TripStore.initialized) {
      return;
    }
    PersistentStorage.persistProp(TripStore.USER_NAME, 'xxx');
    PersistentStorage.persistProp(TripStore.TRIPS_KEY, '[]');
    TripStore.initialized = true;
  }

  static getUserName(): string {
    return AppStorage.get<string>(TripStore.USER_NAME) ?? 'xxx';
  }

  static getAll(): Trip[] {
    const raw = AppStorage.get<string>(TripStore.TRIPS_KEY);
    if (!raw || raw.length === 0) {
      return [];
    }
    try {
      return JSON.parse(raw) as Trip[];
    } catch (_e) {
      return [];
    }
  }

  static addTrip(trip: TripInput): Trip {
    const record: Trip = {
      id: `${Date.now()}`,
      origin: trip.origin,
      destination: trip.destination,
      purpose: trip.purpose,
      languageFamiliarity: trip.languageFamiliarity,
      customsFamiliarity: trip.customsFamiliarity,
      travelConfidence: trip.travelConfidence
    };
    const trips = TripStore.getAll();
    trips.unshift(record);
    AppStorage.setOrCreate(TripStore.TRIPS_KEY, JSON.stringify(trips));
    return record;
  }

  static getById(id: string): Trip | undefined {
    return TripStore.getAll().find((trip: Trip) => trip.id === id);
  }

  static deleteTrip(id: string): void {
    const trips = TripStore.getAll().filter((trip: Trip) => trip.id !== id);
    AppStorage.setOrCreate(TripStore.TRIPS_KEY, JSON.stringify(trips));
  }
}

TripStore.init();
