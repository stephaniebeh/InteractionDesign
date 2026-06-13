export interface SavedInteraction {
  id: string;
  location: string;
  context: string;
  interpretation: string;
  action: string;
  timestamp: string;
  accentColor: string;
}

/** In-memory + persistent interaction history. */
export class InteractionStore {
  static readonly KEY: string = 'savedInteractions';

  static init(): void {
    PersistentStorage.persistProp(InteractionStore.KEY, '[]');
  }

  static getAll(): SavedInteraction[] {
    const raw = AppStorage.get<string>(InteractionStore.KEY);
    if (!raw || raw.length === 0) {
      return [];
    }
    try {
      return JSON.parse(raw) as SavedInteraction[];
    } catch (_e) {
      return [];
    }
  }

  static save(record: SavedInteraction): void {
    const records = InteractionStore.getAll();
    records.unshift(record);
    AppStorage.setOrCreate(InteractionStore.KEY, JSON.stringify(records));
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
}
