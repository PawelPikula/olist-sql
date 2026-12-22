# Analiza e-commerce w SQL: sklep Olist

Analiza ok. 100 tys. zamówień brazylijskiego marketplace'u Olist (2016–2018) w PostgreSQL. Projekt odpowiada na 7 pytań biznesowych: o sprzedaż, kategorie produktów, logistykę, lojalność klientów, sprzedawców i płatności. Każde pytanie to osobny plik SQL, a wyniki są zapisane w folderze `wyniki/`.

## Najważniejsze wnioski

![Średnia ocena a opóźnienie dostawy](wykresy/opoznienia_oceny.png)

1. **Opóźnienia niszczą oceny.** Zamówienia dostarczone na czas mają średnią ocenę 4,28. Przy opóźnieniu ponad tygodnia spada ona do 1,69, a 70% takich klientów wystawia ocenę 1. Już 1–3 dni spóźnienia obniżają średnią o cały punkt.
2. **Problem leży na północnym wschodzie kraju.** W stanach AL i MA spóźnia się 20–24% zamówień, a w SP, MG i PR tylko 5–6%. Dostawa do AL trwa średnio 24 dni, a w obrębie SP niecałe 9.
3. **Klienci prawie nie wracają.** Tylko 3% klientów złożyło więcej niż jedno zamówienie. Dla firmy to sygnał, że warto zainwestować w utrzymanie klientów, a nie tylko w pozyskiwanie nowych.
4. **Sprzedaż jest mocno skoncentrowana.** 10% najlepszych sprzedawców daje 67% przychodu. 17 z 72 kategorii (zdrowie i uroda, zegarki, dom) odpowiada za ok. 80% sprzedaży.
5. **Sprzedaż szybko rosła przez cały 2017 rok** (z ok. 112 tys. do 700–1000 tys. BRL miesięcznie), a od początku 2018 r. utrzymuje się na podobnym poziomie. Najlepszym miesiącem był listopad 2017 (Black Friday).
6. **Im droższe zamówienie, tym więcej rat.** Przy zamówieniach powyżej 500 BRL klienci płacący kartą rozkładają płatność średnio na 7 rat, a przy zamówieniach do 50 BRL na niecałe 2.

![Miesięczny przychód](wykresy/sprzedaz_miesieczna.png)

## Pytania i pliki

| Plik | Pytanie | Techniki SQL |
|---|---|---|
| `03_sprzedaz_miesieczna.sql` | Jak zmieniała się sprzedaż miesiąc do miesiąca? | CTE, `DATE_TRUNC`, `LAG` |
| `04_kategorie_pareto.sql` | Które kategorie dają 80% przychodu? | `SUM() OVER`, suma skumulowana, `RANK` |
| `05_opoznienia_oceny.sql` | Jak opóźnienie dostawy wpływa na ocenę? | CTE, `CASE`, `FILTER` |
| `06_stany_dostawy.sql` | Gdzie dostawy spóźniają się najczęściej? | `FILTER`, `HAVING`, `DENSE_RANK` |
| `07_powracajacy_klienci.sql` | Ilu klientów wraca i po jakim czasie? | `ROW_NUMBER`, `LEAD`, `PERCENTILE_CONT` |
| `08_sprzedawcy.sql` | Jak skoncentrowany jest przychód sprzedawców? | `NTILE`, funkcje okna |
| `09_platnosci.sql` | Czy przy wyższych kwotach płaci się w ratach? | CTE, `CASE`, `FILTER` |

## Struktura projektu

```
sql/01_schemat.sql   tabele, klucze główne i obce, indeksy
sql/02_import.sql    import plików CSV i kontrola liczby wierszy
sql/03-09_*.sql      analizy (po jednym pytaniu na plik)
wyniki/              wyniki zapytań w CSV
wykresy/             wykresy do README (tworzy je wykresy.py)
```

## Jak uruchomić

1. Pobierz [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) i rozpakuj pliki CSV do folderu `data/`.
2. Utwórz bazę i zaimportuj dane (z głównego folderu projektu):

```bash
createdb olist
psql -d olist -f sql/01_schemat.sql
psql -d olist -f sql/02_import.sql
```

3. Uruchom wybraną analizę, np. `psql -d olist -f sql/05_opoznienia_oceny.sql`.
4. Opcjonalnie odtwórz wykresy: `python wykresy.py` (wymaga pandas i matplotlib).

## Uwagi do danych

- Analizy sprzedaży obejmują tylko zamówienia ze statusem `delivered`.
- Przychód to suma cen produktów, bez kosztów wysyłki, w realach brazylijskich (BRL).
- Klienta identyfikuje `customer_unique_id`, bo `customer_id` jest nadawany osobno dla każdego zamówienia.
- Dane z 2016 r. i z września 2018 r. są niepełne, więc analiza miesięczna obejmuje okres od stycznia 2017 do sierpnia 2018.

## Narzędzia

PostgreSQL 16, psql, DBeaver, Python (pandas, matplotlib) do wykresów.

Autor: Paweł Pikula
