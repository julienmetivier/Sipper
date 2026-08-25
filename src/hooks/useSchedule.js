import { useEffect, useState } from "react";
import { isSupabaseConfigured, supabase } from "../lib/supabaseClient";

/**
 * Loads the cocktail/mocktail schedule from the `schedule` table in
 * Supabase. See supabase/schedule.sql for the table definition + seed data.
 */
export function useSchedule() {
  const [rows, setRows] = useState(null);
  const [error, setError] = useState(
    isSupabaseConfigured
      ? null
      : new Error(
          "Supabase isn't configured yet — add VITE_SUPABASE_URL and " +
            "VITE_SUPABASE_ANON_KEY to .env.local (see .env.example)."
        )
  );

  useEffect(() => {
    if (!isSupabaseConfigured) return;
    let cancelled = false;

    supabase
      .from("schedule")
      .select("*")
      .order("week", { ascending: true })
      .then(({ data, error }) => {
        if (cancelled) return;
        if (error) setError(error);
        else setRows(data);
      });

    return () => {
      cancelled = true;
    };
  }, []);

  return { rows, error };
}
