import { DateTime } from "luxon";

export function shiftToLocal(
  isoTimestamp: string,
  timezone: string,
  format: string = "ff",
): string {
  return DateTime.fromISO(isoTimestamp, { zone: "utc" })
    .setZone(timezone)
    .toFormat(format);
}

export function nowInZone(timezone: string): DateTime {
  return DateTime.now().setZone(timezone);
}

export function isShiftActiveNow(
  startTime: string, // HH:MM:SS
  endTime: string,
  activeDays: number[],
  timezone: string,
): boolean {
  const now = nowInZone(timezone);
  const dow = now.weekday % 7; // Luxon: Mon=1..Sun=7. Map Sun→0.
  if (!activeDays.includes(dow)) return false;

  const [sh, sm] = startTime.split(":").map(Number);
  const [eh, em] = endTime.split(":").map(Number);
  const start = now.set({ hour: sh, minute: sm, second: 0, millisecond: 0 });
  const end = now.set({ hour: eh, minute: em, second: 0, millisecond: 0 });
  return now >= start && now <= end;
}
