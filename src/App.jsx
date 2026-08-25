import { useState } from "react";
import { getDateRange, getMonth, SPIRIT_STYLES } from "./data";
import { useSchedule } from "./hooks/useSchedule";

function groupByMonth(items) {
  return items.reduce((acc, item) => {
    const month = getMonth(item.week);
    if (!acc[month]) acc[month] = [];
    acc[month].push(item);
    return acc;
  }, {});
}

function SpiritPill({ spirit }) {
  const s = SPIRIT_STYLES[spirit] || SPIRIT_STYLES.amaro;
  return (
    <span className={`inline-block text-xs font-medium px-2 py-0.5 rounded-full border ${s.bg} ${s.text} ${s.border}`}>
      {s.label}
    </span>
  );
}

function MocktailPill() {
  return (
    <span className="inline-block text-xs font-medium px-2 py-0.5 rounded-full border bg-teal-50 text-teal-700 border-teal-200">
      Mocktail
    </span>
  );
}

function ScheduleCard({ item, isActive, onClick }) {
  const { label } = getDateRange(item.week);
  const isMocktail = item.kind === "mocktail";
  return (
    <button
      onClick={onClick}
      className={`text-left w-full rounded-lg border p-4 transition-colors cursor-pointer ${
        isActive ? "border-stone-800 bg-white" : "border-stone-200 bg-white hover:border-stone-400"
      }`}
    >
      <p className="text-xs text-stone-400 mb-2 font-medium tracking-wide uppercase">
        Wk {item.week} · {label}
      </p>
      <p className={`font-semibold text-base mb-3 ${isActive ? "text-stone-900" : "text-stone-700"}`}>
        {item.name}
      </p>
      {isMocktail ? <MocktailPill /> : <SpiritPill spirit={item.spirit} />}
    </button>
  );
}

function DetailPanel({ item }) {
  const { label } = getDateRange(item.week);
  const isMocktail = item.kind === "mocktail";
  return (
    <div className="border border-stone-200 rounded-lg bg-white p-6 mt-6">
      <div className="flex items-start justify-between gap-4 mb-6">
        <div>
          <p className="text-xs text-stone-400 font-medium tracking-wide uppercase mb-1">
            Week {item.week} · {label}
          </p>
          <h2 className="text-2xl font-semibold text-stone-900">{item.name}</h2>
        </div>
        {isMocktail ? <MocktailPill /> : <SpiritPill spirit={item.spirit} />}
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 gap-6">
        <div>
          <h3 className="text-xs font-semibold uppercase tracking-wider text-stone-400 mb-3">
            Ingredients
          </h3>
          <ul className="space-y-2">
            {Object.entries(item.recipe).map(([ingredient, amount]) => (
              <li key={ingredient} className="flex justify-between text-sm">
                <span className="text-stone-600 capitalize">{ingredient}</span>
                <span className="text-stone-900 font-medium tabular-nums">{amount}</span>
              </li>
            ))}
          </ul>
        </div>
        <div>
          <h3 className="text-xs font-semibold uppercase tracking-wider text-stone-400 mb-3">
            Method
          </h3>
          <p className="text-sm text-stone-600 leading-relaxed">{item.method}</p>
        </div>
      </div>
    </div>
  );
}

function Toggle({ value, onChange }) {
  return (
    <div className="inline-flex border border-stone-200 rounded-lg p-0.5 bg-stone-50">
      {["cocktail", "mocktail"].map((opt) => (
        <button
          key={opt}
          onClick={() => onChange(opt)}
          className={`px-4 py-1.5 text-sm font-medium rounded-md transition-colors cursor-pointer ${
            value === opt
              ? "bg-white text-stone-900 border border-stone-200"
              : "text-stone-400 hover:text-stone-600"
          }`}
        >
          {opt === "cocktail" ? "Cocktails" : "Mocktails"}
        </button>
      ))}
    </div>
  );
}

export default function App() {
  const { rows, error } = useSchedule();
  const [mode, setMode] = useState("cocktail");
  const [activeWeek, setActiveWeek] = useState(null);

  const items = (rows ?? []).filter((item) => item.kind === mode);
  const months = groupByMonth(items);
  const activeItem = items.find((item) => item.week === activeWeek);

  function handleModeChange(newMode) {
    setMode(newMode);
    setActiveWeek(null);
  }

  return (
    <div className="max-w-5xl mx-auto px-4 py-10">
      <header className="flex items-start justify-between mb-10">
        <div>
          <h1 className="text-3xl font-semibold text-stone-900 tracking-tight">Sipper</h1>
          <p className="text-stone-400 text-sm mt-1">Your summer cocktail calendar</p>
        </div>
        <Toggle value={mode} onChange={handleModeChange} />
      </header>

      {error && (
        <p className="text-sm text-red-600 border border-red-200 bg-red-50 rounded-lg p-4 mb-6">
          Couldn't load the schedule: {error.message}
        </p>
      )}

      {!error && rows === null && (
        <p className="text-sm text-stone-400">Loading schedule…</p>
      )}

      {Object.entries(months).map(([month, monthItems]) => (
        <section key={month} className="mb-10">
          <h2 className="text-xs font-semibold uppercase tracking-widest text-stone-400 mb-4 pb-2 border-b border-stone-100">
            {month}
          </h2>
          <div
            className="grid gap-3"
            style={{ gridTemplateColumns: "repeat(auto-fill, minmax(180px, 1fr))" }}
          >
            {monthItems.map((item) => (
              <ScheduleCard
                key={item.id}
                item={item}
                isActive={activeWeek === item.week}
                onClick={() => setActiveWeek(activeWeek === item.week ? null : item.week)}
              />
            ))}
          </div>
        </section>
      ))}

      {activeItem && <DetailPanel item={activeItem} />}
    </div>
  );
}
