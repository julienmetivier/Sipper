// The cocktail/mocktail schedule itself lives in Supabase (see
// supabase/schedule.sql and src/hooks/useSchedule.js) — this file now only
// holds presentation helpers that don't belong in the database.

const START = new Date(2025, 5, 1);

function addDays(date, n) {
  const d = new Date(date);
  d.setDate(d.getDate() + n);
  return d;
}

function fmt(date) {
  return date.toLocaleDateString("en-US", { month: "short", day: "numeric" });
}

export function getDateRange(week) {
  const start = addDays(START, (week - 1) * 7);
  const end = addDays(start, 6);
  return { start, end, label: `${fmt(start)} – ${fmt(end)}` };
}

export function getMonth(week) {
  const { start } = getDateRange(week);
  return start.toLocaleDateString("en-US", { month: "long" });
}

export const SPIRIT_STYLES = {
  bourbon: { bg: "bg-amber-100", text: "text-amber-800", border: "border-amber-200", label: "Bourbon" },
  gin:     { bg: "bg-blue-100",  text: "text-blue-800",  border: "border-blue-200",  label: "Gin" },
  tequila: { bg: "bg-green-100", text: "text-green-800", border: "border-green-200", label: "Tequila" },
  rum:     { bg: "bg-red-100",   text: "text-red-800",   border: "border-red-200",   label: "Rum" },
  wine:    { bg: "bg-gray-100",  text: "text-gray-600",  border: "border-gray-200",  label: "Wine" },
  amaro:   { bg: "bg-gray-100",  text: "text-gray-600",  border: "border-gray-200",  label: "Amaro" },
};
