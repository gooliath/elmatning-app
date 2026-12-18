# Elmätning och vatten

Appen för Bergman & Gustavsson Holding AB. Den används för att läsa av elmätarna varje månad, fördela el, vatten och fjärrvärme på hyresgästerna och skapa fakturor som PDF eller text.

Alla som har appen ser samma uppgifter. Det betyder att vem som helst kan göra avläsningen. För att logga in skriver man sitt namn och den gemensamma koden.

## Installera på telefonen
- **iPhone:** öppna länken i Safari. Tryck på Dela (fyrkanten med en pil) och välj **Lägg till på hemskärmen**.
- **Android:** öppna länken i Chrome. Tryck på ⋮ och välj **Lägg till på startskärmen** (det kan också stå **Installera app**).

## Engångsinställning (görs av ägaren)
1. Skapa ett gratis konto på supabase.com och skapa ett nytt projekt (region: Stockholm eller Frankfurt).
2. Öppna **SQL Editor**, klistra in hela `setup.sql` och tryck **Run**.
3. Gå till **Authentication → Users → Add user**:
   - e-post: `avlasning@bg-holding.app`
   - lösenord: `BGH-` följt av koden
   - bocka i **Auto Confirm User**
4. Gå till **Authentication → Sign In / Providers** och stäng av **Allow new users to sign up**.
5. Gå till **Project Settings → API**. Kopiera **Project URL** och **anon public key** och klistra in dem i `config.js`.

Filer: `index.html` är appen, `config.js` innehåller anslutningen till Supabase, `setup.sql` är databasen och `sw.js` och `manifest.webmanifest` gör att appen kan installeras.
