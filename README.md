# Adventure Works Sales Analysis & Dashboard

An end-to-end sales analytics project built on the **Adventure Works** (`adventure_works`) dataset, combining SQL KPI/time-series queries, an Excel sales dashboard, and a Tableau packaged workbook[cite: 1, 2, 3].

## Metrics & Queries Covered

### Executive KPIs (`fact_sales`)
1. **Total Sales Amount** — Gross revenue in millions (`SUM(SalesAmount) / 1000000`)[cite: 1, 3]
2. **Production Cost** — Total product cost in millions (`SUM(TotalProductCost) / 1000000`)[cite: 1, 3]
3. **Profit** — Gross profit in millions (`(SUM(SalesAmount) - SUM(TotalProductCost)) / 1000000`)[cite: 1, 3]
4. **Profit Margin %** — Safe-divided margin percentage using `NULLIF(SUM(SalesAmount), 0)`[cite: 1, 3]
5. **Customer Count** — Distinct customers (`COUNT(DISTINCT CustomerKey)`)[cite: 1, 3]
6. **Order Quantity** — Distinct order line items (`SalesOrderNumber` + `SalesOrderLineNumber`)[cite: 1, 3]
7. **Total Units Sold** — Sum of `OrderQuantity`[cite: 1, 3]
8. **Average Order Value (AOV)** — Revenue per distinct `SalesOrderNumber`[cite: 1, 3]
9. **Total Tax Collected** — Tax revenue in millions (`SUM(TaxAmt) / 1000000`)[cite: 1, 3]
10. **Average Selling Price** — Mean `UnitPrice`[cite: 1, 3]

### Trends, Breakdowns & Filters (`vw_sales_star`)
* **Time Series:** Monthly sales, quarterly sales, yearly sales, and monthly **Sales Amount vs. Production Cost**[cite: 1, 3]
* **Geographic Performance:** Profit by `SalesTerritoryCountry` and sales by `SalesTerritoryRegion`[cite: 1, 3]
* **Year-Specific Views:** Filtered 2014 yearly sales and 2014 regional sales breakdowns[cite: 1, 3]

## How to Run

1. **Database Setup:** Ensure the `adventure_works` database is loaded with `fact_sales` and the `vw_sales_star` view[cite: 1, 3].
2. **SQL Execution:** Run the queries in your SQL client (e.g., MySQL Workbench) to verify KPI outputs and inspect regional/time trends[cite: 1, 3].
3. **BI Review:** Open the `.xlsx` workbook in Microsoft Excel and the Tableau workbook in Tableau Desktop to explore the visual dashboards[cite: 1, 2, 3].

## Notes & Cleanup Suggestions

* **Deduplicate SQL:** Remove the duplicate `ADV(sql) (2).sql` file (or rename the kept file to `sql/adventure_works_kpis.sql`)[cite: 1, 3].
* **Clean Filenames:** Consider kebab-case or snake_case names (e.g., `adventure-works-sales-dashboard.xlsx`) to avoid URL encoding issues in links.
* **Data Hygiene:** Check whether temporary Tableau cache folders (`Data/TableauTemp/...`) were accidentally committed inside any extracted archive[cite: 2].
