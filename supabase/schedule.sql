-- Run this once in the Supabase SQL Editor (Project → SQL Editor → New query)
-- for the project Sipper is wired to. Creates the `schedule` table and
-- seeds it with the original 13-week cocktail + mocktail lineup.

create table if not exists public.schedule (
  id bigint generated always as identity primary key,
  week smallint not null,
  kind text not null check (kind in ('cocktail', 'mocktail')),
  name text not null,
  spirit text,                              -- null for mocktails
  ingredients_needed text[] not null default '{}',
  recipe jsonb not null default '{}'::jsonb, -- { "ingredient": "amount" }
  method text not null,
  unique (week, kind)
);

-- Frontend reads with the anon key, so RLS must explicitly allow SELECT.
-- No insert/update/delete policy is defined, so edits only happen from the
-- Supabase dashboard (or with the service role key), never from the app.
alter table public.schedule enable row level security;

drop policy if exists "public read" on public.schedule;
create policy "public read" on public.schedule
  for select using (true);

insert into public.schedule (week, kind, name, spirit, ingredients_needed, recipe, method) values
(1, 'cocktail', 'Irish Maid', 'bourbon', array['bourbon','lemon','elderflower liqueur','cucumber','ice'],
  '{"bourbon": "2 oz", "lemon juice": "1 oz", "elderflower liqueur": "3/4 oz", "cucumber slices": "3"}',
  'Shake with ice, double strain into a rocks glass over fresh ice, garnish with cucumber.'),
(2, 'cocktail', 'Spaghett', 'amaro', array['light lager beer','Aperol','lemon','ice'],
  '{"light lager": "1 bottle", "Aperol": "1 oz", "lemon juice": "1/2 oz"}',
  'Pour out a little beer from the bottle, add Aperol and lemon juice directly into the bottle, gently mix.'),
(3, 'cocktail', 'Jungle Bird', 'rum', array['dark rum','Campari','pineapple juice','lime','simple syrup','ice'],
  '{"dark rum": "1 1/2 oz", "Campari": "3/4 oz", "pineapple juice": "1 1/2 oz", "lime juice": "1/2 oz", "simple syrup": "1/2 oz"}',
  'Shake with ice and pour over crushed or regular ice.'),
(4, 'cocktail', 'Lillet Vive', 'wine', array['Lillet Blanc','tonic water','cucumber','mint','berries','ice'],
  '{"Lillet Blanc": "2 oz", "tonic water": "4 oz", "cucumber slices": "2-3", "mint": "small handful", "berries": "2-3"}',
  'Build in a wine glass with ice, top with tonic water, stir gently.'),
(5, 'cocktail', 'Whiskey Sour', 'bourbon', array['bourbon','lemon','simple syrup','ice'],
  '{"bourbon": "2 oz", "lemon juice": "3/4 oz", "simple syrup": "3/4 oz"}',
  'Shake with ice and strain into a rocks glass over fresh ice.'),
(6, 'cocktail', 'Siesta', 'tequila', array['tequila blanco','Campari','grapefruit juice','lime','simple syrup','ice'],
  '{"tequila blanco": "2 oz", "Campari": "1/2 oz", "grapefruit juice": "1/2 oz", "lime juice": "3/4 oz", "simple syrup": "1/2 oz"}',
  'Shake with ice and strain into a coupe or rocks glass.'),
(7, 'cocktail', 'Bicicletta', 'wine', array['dry white wine','Campari','soda water','orange','ice'],
  '{"dry white wine": "3 oz", "Campari": "1 1/2 oz", "soda water": "2 oz"}',
  'Build in a wine glass over ice, stir gently, garnish with orange.'),
(8, 'cocktail', 'Eastside', 'gin', array['gin','lime','simple syrup','cucumber','mint','ice'],
  '{"gin": "2 oz", "lime juice": "3/4 oz", "simple syrup": "3/4 oz", "cucumber slices": "2", "mint leaves": "6"}',
  'Lightly muddle cucumber and mint, shake with ice, double strain into a chilled coupe.'),
(9, 'cocktail', 'El Diablo', 'tequila', array['tequila blanco','crème de cassis','lime','ginger beer','ice'],
  '{"tequila blanco": "1 1/2 oz", "crème de cassis": "1/2 oz", "lime juice": "1/2 oz", "ginger beer": "3 oz"}',
  'Shake tequila, cassis, and lime with ice, strain over ice, top with ginger beer.'),
(10, 'cocktail', 'Enzoni', 'gin', array['gin','Campari','lemon','simple syrup','green grapes','ice'],
  '{"gin": "1 oz", "Campari": "1 oz", "lemon juice": "3/4 oz", "simple syrup": "1/2 oz", "green grapes": "5"}',
  'Muddle grapes, shake with remaining ingredients and ice, double strain over fresh ice.'),
(11, 'cocktail', 'Gold Rush', 'bourbon', array['bourbon','lemon','honey syrup','ice'],
  '{"bourbon": "2 oz", "lemon juice": "3/4 oz", "honey syrup": "3/4 oz"}',
  'Shake with ice and strain over a large cube or into a coupe.'),
(12, 'cocktail', 'Cynar Spritz', 'amaro', array['Cynar','prosecco','soda water','orange','ice'],
  '{"Cynar": "2 oz", "prosecco": "3 oz", "soda water": "1 oz"}',
  'Build in a wine glass over ice, stir gently, garnish with orange.'),
(13, 'cocktail', 'Rosita', 'tequila', array['reposado tequila','sweet vermouth','dry vermouth','Campari','Angostura bitters','ice'],
  '{"reposado tequila": "1 1/2 oz", "sweet vermouth": "1/2 oz", "dry vermouth": "1/2 oz", "Campari": "1/2 oz", "Angostura bitters": "1 dash"}',
  'Stir with ice and strain into a rocks glass over a large cube, garnish with grapefruit peel.'),

(1, 'mocktail', 'Cucumber Elderflower Fizz', null, array['cucumber','lemon','elderflower syrup','soda water','ice'],
  '{"cucumber slices": "4", "lemon juice": "3/4 oz", "elderflower syrup": "3/4 oz", "soda water": "3 oz"}',
  'Muddle cucumber lightly, shake lemon and elderflower with ice, strain over fresh ice, top with soda water.'),
(2, 'mocktail', 'Citrus Aperitif Soda', null, array['non-alcoholic aperitif','lemon','sparkling water','ice'],
  '{"non-alcoholic aperitif": "2 oz", "lemon juice": "1/2 oz", "sparkling water": "3 oz"}',
  'Build over ice in a tall glass and stir gently.'),
(3, 'mocktail', 'Pineapple Bitter Spritz', null, array['pineapple juice','lime','non-alcoholic bitter aperitif','simple syrup','ice'],
  '{"pineapple juice": "2 oz", "lime juice": "1/2 oz", "non-alcoholic bitter aperitif": "1 oz", "simple syrup": "1/4 oz"}',
  'Shake with ice and pour over fresh ice.'),
(4, 'mocktail', 'Berry Mint Tonic', null, array['berries','mint','tonic water','cucumber','ice'],
  '{"berries": "3-4", "mint leaves": "6", "tonic water": "4 oz", "cucumber slices": "2"}',
  'Build in a wine glass with ice and stir gently.'),
(5, 'mocktail', 'Honey Lemon Sour', null, array['lemon','honey syrup','sparkling water','ice'],
  '{"lemon juice": "3/4 oz", "honey syrup": "3/4 oz", "sparkling water": "2 oz"}',
  'Shake lemon and honey syrup with ice, strain over fresh ice, top with sparkling water.'),
(6, 'mocktail', 'Grapefruit Lime Cooler', null, array['grapefruit juice','lime','simple syrup','soda water','ice'],
  '{"grapefruit juice": "2 oz", "lime juice": "3/4 oz", "simple syrup": "1/2 oz", "soda water": "2 oz"}',
  'Shake juice and syrup with ice, strain over fresh ice, top with soda water.'),
(7, 'mocktail', 'Orange Bitter Spritz', null, array['non-alcoholic bitter aperitif','orange','soda water','ice'],
  '{"non-alcoholic bitter aperitif": "2 oz", "soda water": "3 oz", "orange slice": "1"}',
  'Build over ice in a wine glass and stir gently.'),
(8, 'mocktail', 'Eastside Cooler', null, array['cucumber','mint','lime','simple syrup','soda water','ice'],
  '{"cucumber slices": "3", "mint leaves": "6", "lime juice": "3/4 oz", "simple syrup": "3/4 oz", "soda water": "2 oz"}',
  'Muddle cucumber and mint lightly, shake with lime and syrup, strain over ice, top with soda water.'),
(9, 'mocktail', 'Blackcurrant Ginger Fizz', null, array['blackcurrant syrup','lime','ginger beer','ice'],
  '{"blackcurrant syrup": "1/2 oz", "lime juice": "1/2 oz", "ginger beer": "4 oz"}',
  'Build over ice and stir gently.'),
(10, 'mocktail', 'Grape Lemon Smash', null, array['green grapes','lemon','simple syrup','sparkling water','ice'],
  '{"green grapes": "5", "lemon juice": "3/4 oz", "simple syrup": "1/2 oz", "sparkling water": "2 oz"}',
  'Muddle grapes, shake with lemon and syrup, strain over fresh ice, top with sparkling water.'),
(11, 'mocktail', 'Honey Gold Fizz', null, array['lemon','honey syrup','ginger ale','ice'],
  '{"lemon juice": "3/4 oz", "honey syrup": "3/4 oz", "ginger ale": "3 oz"}',
  'Shake lemon and honey syrup with ice, strain over fresh ice, top with ginger ale.'),
(12, 'mocktail', 'Herbal Citrus Spritz', null, array['non-alcoholic amaro','orange','soda water','ice'],
  '{"non-alcoholic amaro": "2 oz", "soda water": "3 oz", "orange slice": "1"}',
  'Build over ice and stir gently.'),
(13, 'mocktail', 'Bittersweet Grapefruit Soda', null, array['grapefruit juice','non-alcoholic bitter aperitif','soda water','ice'],
  '{"grapefruit juice": "2 oz", "non-alcoholic bitter aperitif": "1 oz", "soda water": "2 oz"}',
  'Build over ice and stir gently.')
on conflict (week, kind) do nothing;
