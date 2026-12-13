# Nädal 5: Visualiseerimise disain -- UrbanStyle'i investori dashboard

## Mida ma tegin
- Minu roll meeskonnas oli **D: Investor Dashboard** ja meeskonna koondvaate kokkupanek.
- Ühendasin Power BI Supabase'i andmebaasiga ja tõin sisse tabelid sales, customers ja products.
- Tegin juhendi järgi esimese lehe: müügitrend, top 10 toodet, müügi jaotus müügikoha järgi ja kaks filtrit (kuupäev ja müügikoht).
- Tegin investorile eraldi lehe: 4 KPI-kaarti, müügitulu trend 2023-2024 ja lühike kokkuvõte.
- Kontrollisin andmete kvaliteeti SQL päringutega.

![Investori dashboard](individual/week5_investor_dashboard.png)

## Äritõlgendus
- **KPI-kaardid** näitavad, et kogutulu on 2,91 mln €, ostnud kliente on 2551 ja keskmine ost on 288 €. Müügitulu kasvas 2024. aastal 19,1% võrreldes 2023. aastaga (1,23 -> 1,47 mln €).
- **Trendidiagramm** näitab, et kõrgeim kuu oli detsember 2024 (~171 tuh €). Äriliselt tähendab see, et ettevõte kasvab ja aasta lõpuks tasub varuda rohkem kaupa.
- **Müük on hajutatud:** Tallinn 37,5%, Online 34,6%, Tartu 17,9%, Pärnu 9,9%. Investori jaoks vähendab see riski, sest müük ei sõltu ainult ühest kohast.

## Disainiotsused
- Trend on joondiagrammina ja üksikud numbrid KPI-kaartidena, et investor saaks olukorrast kiiresti aru.
- Investori lehel algab trendi telg nullist, et kasv ei paistaks suurem, kui see tegelikult on.
- Trend näitab ainult terveid aastaid 2023 ja 2024. 2025. aastast on andmed ainult jaanuari ja veebruari kohta.
- Kasutasin ühte põhivärvi (teal `#009B8D`) ja suurt kirja, et numbrid oleksid kohe näha.

## Mida andmetest leidsin
- Müükides duplikaate ei ole (10 118 rida).
- 988 müügil (9,8%) puudub klient. See võib olla anonüümne ost või puuduv info.
- 195 müüki on negatiivse summaga (-57,8 tuh €), tõenäoliselt tagastused. Need on kogutulust maha arvestatud.
- 32 müügi kuupäev ei klapi arve numbriga.

## Peamiselt õppisin
- Samadest andmetest tuleb eri inimestele teha erinev vaade. Investor vajab kokkuvõtet, mitte detaile.
- Telje algus muudab seda, kui suurena kasv paistab.
- Enne numbrite näitamist tuleb kontrollida, mis perioodi need hõlmavad ja kas andmed on korras.

## Failid
- `individual/urbanstyle_week5_dashboard_berent.pbix` -- minu Power BI dashboard (lehed "Lk 1" ja "Investor"). Lehel "Lk 1" on müügikoha filtris valitud Online, kogu müügi nägemiseks eemalda valik.
- `individual/week5_investor_dashboard.png` -- investori lehe ekraanipilt
- `individual/week5_dashboard_lk1.png` -- esimese lehe ekraanipilt (ilma filtrita)
- `individual/week5_investor_queries.sql` -- minu SQL päringud
- `team/week5_investori_koondvaade.png` -- meeskonna koondvaade

## Tööriistad
Power BI Desktop, Supabase (PostgreSQL), Google Slides

## Meeskonna töö
- [Meeskonna esitlus](https://docs.google.com/presentation/d/1GAFoW5V17czYVwWCB2A78J3brojfkoeCm3aXFH7U_Yk/edit)
- Vaated: Kairi Kiik (A, CEO), Katri Vaik (B, turundus), Virko Kuusk (C, operatsioonid), Berent Mere (D, investor)
- **Soovitus Kristile:** keskenduda e-poe kasvule (juba 34,6% müügist) ja meesteriiete laoplaneerimisele (laoseis oli 18,4% juhtudest alla tellimispiiri).
- **Puudusid andmed:** kampaaniate kulud, mistõttu ei saanud arvutada turunduse tasuvust (ROI).

![Meeskonna koondvaade](team/week5_investori_koondvaade.png)

## AI kasutamine
Kasutasin Claude'i: ta aitas Power BI lehti ja koondslaidi kokku panna, kirjutada SQL päringuid ja selle README mustandit. Numbrid on Supabase'i päringutega üle kontrollitud.
