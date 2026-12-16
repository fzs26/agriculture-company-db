# Agriculture Company Database System (ITEC-211)

Relational database project organizing **Farmers**, **Farms**, **Crops**, and **Sales** (`1:M` relationships via `Farmer_ID`, `Farm_ID`, and `Crop_ID`) for **Sanad (20260983)**, **Ziyad (202601248)**, and **Faris (202608947)** at Jazan University.

## Project Files
- `database/farm_db.sql`: Database schema (`CREATE TABLE`), sample records (`INSERT`), and `JOIN` queries.
- `README.md`: Summary of organized tables and brief query output.

## Sample Output — JOIN (`Sales` + `Crops`)
| Sale_ID | Sale_Date | Crop_Name | Quantity_Sold | Total_Amount |
| :--- | :--- | :--- | :--- | :--- |
| 401 | 2026-11-18 | Tomato | 50.00 | 225.00 |
| 402 | 2026-12-03 | Mango | 20.00 | 160.00 |
| 403 | 2026-11-14 | Cucumber | 40.00 | 140.00 |

## Sample Output — Full JOIN (`Farmers` → `Farms` → `Crops` → `Sales`)
| Farmer_Name | Farm_Name | Location | Crop_Name | Quantity_Sold | Total_Amount |
| :--- | :--- | :--- | :--- | :--- | :--- |
| SAAD | AL-WAHA FARM | JAZAN | Tomato | 50.00 | 225.00 |
| AHMED | GREEN FARM | ABU ARISH | Mango | 20.00 | 160.00 |
| SAUDE | AL-NAKHEEL FARM | JAZAN | Cucumber | 40.00 | 140.00 |
