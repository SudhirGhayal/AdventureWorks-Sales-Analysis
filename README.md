# Adventure Works Sales Analysis

An end-to-end sales analytics project using **Microsoft Excel, MySQL, Power BI, and Tableau** to explore sales performance, production costs, profitability, products, customers, and regional trends.

> **Project type:** Group project  
> **Analysis period:** December 2010 – January 2014  
> **Dataset:** Adventure Works sales and dimension tables

## Project Overview

Adventure Works Cycles is a multinational bicycle manufacturer. This project combines two internet-sales fact tables and enriches the transactions with customer, product, date, and sales-territory information. The resulting data is analyzed using SQL and presented through interactive dashboards in Excel, Power BI, and Tableau.

The analysis focuses on:
- Overall sales, production cost, profit, order quantity, and customer metrics
- Year-, quarter-, and month-wise sales trends
- Product and customer performance
- Regional sales performance
- Sales compared with production costs

## Key Results

| KPI | Result |
|---|---:|
| Total sales | **$29.36M** |
| Production cost | **$17.28M** |
| Total profit | **$12.08M** |
| Profit margin | **41.1%** |
| Sales quantity | **60,398** |
| Orders | **27,659** |
| Customers | **18,484** |

*Figures are based on the project presentation and SQL analysis. “Sales quantity” represents the sum of order quantities; the presentation separately reports 60,398 order lines.*

## Tools and Technologies

| Tool | Use |
|---|---|
| Microsoft Excel | Data preparation, pivot tables, charts, and dashboard |
| MySQL | Combining tables, joins, date calculations, KPI calculations, and business queries |
| Power BI | Interactive sales dashboard and visual analysis |
| Tableau | Sales dashboard and product/region analysis |

## Dashboards

The project includes dashboards built in Excel, Power BI, and Tableau.

Add the Tableau preview image to `Tableau/TableauDashboard.webp` and it will display here:

![Adventure Works Tableau Sales Dashboard](Tableau/TableauDashboard.webp)

## Repository Structure

```text
AdventureWorks-Sales-Analysis/
├── README.md
├── Dataset/
│   ├── FactInternetSales.xlsx
│   ├── Fact_Internet_Sales_New.xlsx
│   ├── DimCustomer.xlsx
│   ├── DimDate.xlsx
│   ├── DimProduct.xlsx
│   ├── DimProductCategory.xlsx
│   ├── DimProductSubCategory.xlsx
│   └── DimSalesTerritory.xlsx
├── Excel/
│   └── Projectfinal.xlsx
├── PowerBI/
│   └── AdventureWorks_PowerBI.pbix
├── Tableau/
│   ├── AdventureSales.twbx
│   └── TableauDashboard.webp
├── SQL/
│   └── MYSQL Project.sql
├── Presentation/
│   └── Final_Adventure_Works_Presentation_v2_group6.pptx
└── Documentation/
    └── Adventure details.docx
```

## SQL Analysis

The MySQL script covers the following tasks:

1. Combine the two internet-sales fact tables using `UNION ALL`.
2. Add product details using product-key joins.
3. Add customer names and product unit prices.
4. Derive calendar and financial date fields, including year, month, quarter, weekday, financial month, and financial quarter.
5. Calculate sales amount.
6. Calculate production cost.
7. Calculate profit.
8. Analyze year-wise, month-wise, and quarter-wise sales.
9. Compare sales and production costs.
10. Rank products and customers by sales.
11. Analyze sales by sales territory.
12. Calculate overall dashboard KPIs.

See [`SQL/MYSQL Project.sql`](SQL/MYSQL%20Project.sql) for the queries.

## Business Insights

The project presentation highlights these findings:

- **2013 was the peak sales year**, with approximately $16.35M in sales.
- **Bikes accounted for 96.5% of sales** in the category mix shown in the presentation.
- **Road Bikes led product-subcategory sales**, at approximately $14.52M.
- **Australia and the Southwest** were among the strongest sales territories in the reported analysis.
- **Q4 contributed around 31% of sales**, and December was the strongest month in the reported monthly trend.
- The presentation recommends cross-selling accessories and clothing, maintaining stock for leading bike ranges, improving weaker regions, planning for seasonality, and reducing production costs.

## How to Explore

1. Open the Excel workbook to review the prepared data and dashboard.
2. Open the Power BI `.pbix` file in Power BI Desktop.
3. Open the Tableau `.twbx` file in Tableau Desktop or Tableau Reader.
4. Run the SQL script in MySQL after importing the required source tables and adjusting table names if your import process uses different names.

## Notes and Limitations

- The source data files are included separately from the analysis workbooks. Make sure the required source tables are imported before running the SQL script.
- The Tableau packaged workbook may contain an extract and/or references to local data paths. If Tableau prompts for a missing source, reconnect it to the supplied dataset.
- Power BI Desktop is required to edit the `.pbix` report. Availability and editing support can vary by operating system.
- Review dataset licensing and sharing permissions before making raw data publicly available.
- Large binary files may exceed GitHub's normal file-size limits. Consider Git LFS for large workbooks, or provide instructions for obtaining the data instead of committing every raw file.

## Team

The group presentation credits the following project members:

- Nakul Pawar
- Dupati Srivarshini
- Meghana Thummalapelli
- Amitha P V
- Shaik Khalid Basha
- Sujata More
- Sudhir Ghayal

## Author

**Sudhir Ghayal**  
GitHub: [@SudhirGhayal](https://github.com/SudhirGhayal)

---

If you find this project useful, feel free to explore the dashboards and SQL analysis.
