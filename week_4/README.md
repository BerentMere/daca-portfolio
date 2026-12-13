# Nädal 4: SQL agregatsioon -- UrbanStyle'i müügi koondandmed

## Mida ma tegin
- Minu roll meeskonnas oli **A: Müügi koondandmed**. Ülesanne oli anda Kristile (CEO) 2024. aasta müüginumbrid juhatuse koosolekuks.
- Arvutasin müügi kuude kaupa: tellimuste arv, kogukäive ja keskmine tellimus (GROUP BY).
- Arvutasin müügi kategooriate kaupa (JOIN, GROUP BY, HAVING).
- Leidsin muutuse ja kasvu protsendi võrreldes eelmise kuuga (CTE ja LAG).

![Müügi koondandmed](individual/week4_myyk_koondandmed.png)

## Peamised tulemused (2024)
| Näitaja | Tulemus |
|---|---|
| Kogukäive | 1 470 358 € |
| Tellimusi | 5137 |
| Keskmine tellimus | 286,23 € |
| Parim kuu | detsember, 170 623 € (+54,3% võrreldes novembriga) |
| Halvim kuu | jaanuar, 85 619 € |
| Suurim langus | september, -24,6% |
| Suurimad kategooriad | meeste riided, jalanõud ja naiste riided, kokku 75,6% käibest |

## Mida see äriliselt tähendab
- Müük kasvas aasta jooksul, aga sügisel oli märgatav langus.
- Oktoobris kasvas käive 16,8%, kuigi tellimusi oli peaaegu sama palju (391 ja septembris 392). Kasv tuli suuremast keskmisest tellimusest (278,74 -> 326,40 €).
- **Soovitus:** uurida sügisest langust, tõsta keskmist tellimust ning planeerida varud ja turundus hooaja järgi.
- Hooajalisuse kinnitamiseks on vaja võrrelda ka teiste aastatega.

## Peamiselt õppisin
- WHERE filtreerib ridu enne grupeerimist, HAVING filtreerib gruppe pärast grupeerimist.
- CTE teeb pika päringu loetavamaks ja LAG võimaldab võrrelda kuud eelmise kuuga.
- Kuupäevafiltril peab olema ka lõpp. Ilma selleta tulid 2024. aasta tulemustesse sisse ka 2025. ja 2026. aasta read.

## Failid
- `individual/week4_myyk_aggregation.sql` -- minu SQL päringud
- `individual/week4_myyk_koondandmed.png` -- minu slaid tulemustega

## Meeskonna töö
- [Meeskonna esitlus](https://docs.google.com/presentation/d/17S_SlFMHLkdP9WDCvp0PpUBJwO9S7kaaCtvrri3pVv4/edit)
- Rollid: Berent Mere (A, müük), Kairi Kiik (B, kliendigrupid), Katri Vaik (C, inventuur), Virko Kuusk (D, turunduskampaaniate ROI)

## AI kasutamine
Claude aitas selle README koostada ja kontrollida, et slaidi numbrid klapivad SQL päringute tulemustega.
