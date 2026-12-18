# Nädal 6: Andmelugu ja dashboardi viimistlus -- UrbanStyle'i Pärnu kauplus

## Mida ma tegin
- Minu roll meeskonnas oli **C: Pärnu kauplus**. Anna (Marketing Lead) soovis, et iga kauplus saaks oma vaate ja dashboard jutustaks lugu.
- Lisasin oma nädal 5 Power BI-failile uue lehe **Pärnu**. Lehe filter on Müügikoht = Pärnu.
- Lehel on juhtide kokkuvõte, 4 KPI-d (käive, tellimused, keskmine ost, kliendid), kuukäibe trend 2024, kvartalite võrdlus 2023 vs 2024 ja TOP 5 toodet.
- Kuukäibe graafikul on kaks annotatsiooni (hooaja tipp ja madalseis) ning viitejoon aasta keskmise kuukäibega (11 609 €).
- Power BI Service'isse avaldada (live URL) ei õnnestunud, sest Power BI teenusesse sisselogimine ei õnnestunud. Seepärast on dashboard siin pildi ja PDF-ina, nagu juhend lubab.

![Pärnu dashboard](individual/week6_parnu_dashboard_screenshot.png)

## Andmelugu
UrbanStyle'i Pärnu kauplus asub suvekuurordis, seega eeldasime, et suvi toob suurema osa aasta käibest. Andmed näitavad teist pilti: juuni–august tõi 2024. aastal 29% käibest, aga hooaeg kestis oktoobrini ja juuli–oktoober tõi kokku 44% (tipp oli august, 17 102 €). Talv on nõrk: jaanuaris oli käive 5 647 €, alla poole keskmisest kuust, ja I kvartal langes 2023. aastaga võrreldes 15%, samal ajal kui III kvartal kasvas 16%. Suvi ja sügis kompenseerisid 2024. aastal talve küll ära (III ja IV kvartali kasv +11 531 €, I ja II kvartali langus −5 790 €), aga talv jääb nõrgaks, seega soovitame Pärnule talvestrateegiat (kampaaniad ja üritused jaanuaris–veebruaris) ning sügishooaja pikendamist.

Juhtide kokkuvõte (5 järeldust): [week6_executive_summary.md](individual/week6_executive_summary.md)

## Peamiselt õppisin
- Annotatsioon ja viitejoon muudavad graafiku looks: lugeja näeb kohe, millal Pärnu on keskmisest üle ja millal alla.
- Eeldust tuleb andmetega kontrollida. Arvasin, et suvi toob üle poole käibest, aga Pärnus oli see 29% ja hooaeg kestab sügiseni.
- Visuaali filtriga saab samal lehel näidata nii 2024. aastat kui ka 2023. ja 2024. aasta võrdlust.

## Failid
- `individual/urbanstyle_week6_dashboard_berent.pbix` -- Power BI-fail (nädal 5 fail + uus leht „Pärnu“)
- `individual/week6_parnu_dashboard_screenshot.png` -- Pärnu lehe pilt
- `individual/urbanstyle_week6_dashboard_berent.pdf` -- kogu aruanne PDF-ina (Pärnu on 3. lehekülg)
- `individual/week6_parnu_narrative.md` -- andmelugu
- `individual/week6_executive_summary.md` -- juhtide kokkuvõte

## Meeskonna töö
Meie meeskond UrbanStyle G2 · Kliendid-Turundus analüüsis UrbanStyle'i 4 asukohta. Minu panus: Pärnu kaupluse dashboard ja andmelugu.

## AI kasutamine
Claude aitas Pärnu lehe Power BI-s üles ehitada ja selle README kirjutada. Kõik numbrid on kontrollitud müügiandmete vastu.
