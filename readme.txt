BLINKIT DELIVERY SLA DIAGNOSTIC — STAGE 1
Practice dataset: 1,000 simulated orders across 3 cities, 6 clusters, 6 categories and 7 dates.
Files:
- blinkit_sla_practice_dataset.csv: import into MySQL and Tableau
- blinkit_sla_stage1_setup.sql: create database/table and verify import

Important:
- This is synthetic practice data, not actual Blinkit operational data.
- KPI: on-time = delivery_minutes <= 10, counted over Delivered orders only.
- Cancelled orders have a blank delivery_minutes value and must be excluded from the on-time KPI denominator.
- The 24 cluster-hour cells are 6 clusters × 4 hour bands:
  Morning 06:00–10:59; Afternoon 11:00–15:59; Evening 16:00–19:59; Night 20:00–23:59.
- order_hour is stored as an integer from 6 through 23. Derive hour_band in SQL/Tableau.
- Dates are 2026-11-01 through 2026-11-07.
