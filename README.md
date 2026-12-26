# Which Nigerian states are raising more of their own money?

**Tools:** Excel (Power Query, PivotTables), PostgreSQL, Tableau

**Dashboard:** [Nigerian State Revenue 2019-2025 on Tableau Public](https://public.tableau.com/views/NigerianStateRevenue2019-2025/StateRevenue)

## Problem

Nigerian states get money from the federal government. They also raise some themselves. The more a state raises, the less it depends on Abuja. I asked two questions:

1. Which states have grown their own revenue the most since 2019?
2. What drove that growth? Taxes, or ministries, departments and agencies (MDAs)?

## Data

I used the National Bureau of Statistics (NBS) workbook on [Internally Generated Revenue at State Level](https://microdata.nigerianstat.gov.ng/index.php/catalog/170). It covers 36 states and the FCT. It runs from 2019 to 2025. I have not included the raw file here. You can download it from NBS.

## Analysis

1. **I cleaned the data in Power Query.** The workbook had five tabs. Their layouts differed. I fixed the headers. I removed total rows and notes. I standardised the state names. Then I joined everything into one table of 259 rows (37 x 7 years).
2. **I checked my work in Excel.** I built a PivotTable of yearly totals. It matched the NBS totals for all seven years.
3. **I compared 2019 with 2025 in PostgreSQL.** I wrote a self-join. It showed each state's growth, and the share that came from MDAs. You can read the queries in [state_revenue_queries.sql](state_revenue_queries.sql).
4. **I built the dashboard in Tableau.** It has three charts. They show growth by state, Lagos against the rest, and Enugu's jump.

## Insights

- **States raised ₦5.15 trillion in 2025.** They raised ₦1.64 trillion in 2019. That is 3.1 times as much, before inflation.
- **Enugu grew the most.** It raised ₦31.1 billion in 2019. It raised ₦406.8 billion in 2025. That is 13 times as much. Katsina (7.6 times) and Imo (7.1 times) followed. Sokoto grew the least (1.1 times).
- **MDAs drove about 92% of Enugu's growth.** They brought in ₦11 billion in 2023. They brought in ₦355 billion in 2025. Tax revenue grew too, but only from ₦23 billion to ₦52 billion.
- **Sales explain much of Enugu's first jump.** The state's [2024 accountability report](https://mbp.en.gov.ng/wp-content/uploads/2024-Enugu-State-Citizens-Accountability-Report.pdf) lists ₦103 billion from sales. That is about two-thirds of its non-tax revenue that year. The state housing corporation alone brought in ₦80 billion.
- **Officials credit land and state assets for 2025.** The head of Enugu's revenue service [says](https://thewhistler.ng/how-enugu-increased-igr-to-n406-8bn-without-raising-taxes-irs-boss/) the state now allocates land at market value. He also cites leases and equity sales. An opposition politician [disputes the total](https://www.vanguardngr.com/2026/02/apc-chieftain-questions-enugus-%E2%82%A6406-77bn-igr-claim/).
- **Taxes drove growth in most states.** MDAs brought in more than half of the growth in only 11 of the 37.
- **The other states together outgrew Lagos.** They raised 3.4 times as much. Lagos raised 2.7 times as much. Lagos still raised about a third of the 2025 total.

## Recommendations

- **Separate one-off sales from repeat income.** Sales drove much of Enugu's 2024 jump. A state can sell a plot or a stake only once. Other states should check how much of this income will return each year before they copy the model.
- **Track taxes and MDAs revenue separately.** A single growth figure hides the source of the money.
- **Study Imo for tax-led growth.** It raised 7.1 times as much. Taxes drove about 86% of that growth.

## Limitations

- I did not adjust the figures for inflation. Real growth is lower.
- NBS calls the non-tax column "Others" for 2019 to 2021. I treated it as MDAs revenue.
- NBS reports Abia's 2025 MDAs revenue as 0. Abia's "Other taxes" rose sharply that year. The state may have recorded the money differently.
- The NBS data does not explain why a state's revenue changed. I used outside sources for Enugu. I did not find an independent audit of its figures.

*Source: [National Bureau of Statistics, Internally Generated Revenue at State Level](https://microdata.nigerianstat.gov.ng/index.php/catalog/170)*
