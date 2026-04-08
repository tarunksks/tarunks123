# Data Analyst Assignment - Solution Overview

## Project Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # Hotel system tables and sample data
│   ├── 02_Hotel_Queries.sql         # Solutions for Hotel Analysis (Q1-Q5)
│   ├── 03_Clinic_Schema_Setup.sql   # Clinic system tables and sample data
│   └── 04_Clinic_Queries.sql        # Solutions for Clinic Analysis (Q1-Q5)
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx         # (To be completed)
├── Python/
│   ├── 01_Time_Converter.py         # (To be completed)
│   └── 02_Remove_Duplicates.py      # (To be completed)
└── README.md                        # This file
```

---

## Phase 1: SQL Proficiency

### Part A: Hotel Management System

#### Schema Overview
- **users**: Customer information with contact details
- **bookings**: Room bookings with dates and user references
- **items**: Menu items with pricing
- **booking_commercials**: Line items connecting bookings to items with quantities

#### Solutions

**Q1: Last Booked Room for Each User**
- Uses a subquery to find the MAX(booking_date) for each user
- Left joins to include users who may not have bookings
- Returns user_id and room_no from their most recent booking

**Q2: Total Billing Amount per Booking (November 2021)**
- Joins bookings with booking_commercials and items
- Calculates amount as: item_quantity × item_rate
- Filters by booking_date in November 2021
- Groups by booking_id to sum amounts per booking

**Q3: Bills > 1000 in October 2021**
- Similar to Q2, but groups by bill_id instead of booking_id
- Uses HAVING clause to filter for bills > $1000
- Filters by bill_date in October 2021

**Q4: Most/Least Ordered Items per Month (2021)**
- Uses window functions (ROW_NUMBER) to rank items by quantity within each month
- Rank 1 = Most ordered, Rank N = Least ordered
- Union combines both result sets
- Ordered by month for clarity

**Q5: Second Highest Bill per Customer/Month (2021)**
- Calculates total billing per customer per month
- Uses ROW_NUMBER() to rank bills in descending order
- Filters for rank = 2 to get second highest
- Useful for identifying top-performing customers by value

---

### Part B: Clinic Management System

#### Schema Overview
- **clinics**: Clinic information with location details (city, state, country)
- **customer**: Patient/customer information
- **clinic_sales**: Revenue transactions with sales channels
- **expenses**: Operational expenses by clinic

#### Solutions

**Q1: Revenue by Sales Channel (Given Year)**
- Simple GROUP BY on sales_channel
- Sums all amounts in clinic_sales for the specified year
- Orders by revenue descending

**Q2: Top 10 Most Valuable Customers**
- Groups clinic_sales by customer (uid)
- Sums total spending per customer
- Uses TOP 10 to limit results
- Joins with customer table for customer names

**Q3: Monthly Profit/Loss Analysis**
- Uses CTEs to aggregate revenue and expenses separately by month
- Calculation: Profit = Revenue - Expenses
- Shows profitable vs. not-profitable status
- Full outer join ensures all months are included even if no revenue/expenses

**Q4: Most Profitable Clinic per City/Month**
- Calculates profit (revenue - expenses) for each clinic per month
- Uses ROW_NUMBER() partitioned by city and month
- Returns clinic with highest profit within each city-month combination
- Useful for identifying top-performing locations

**Q5: Second Least Profitable Clinic per State/Month**
- Similar to Q4, but ranks in ascending order (least profitable first)
- Returns the 2nd least profitable clinic per state-month
- Useful for identifying underperforming clinics that need improvement

---

## Key SQL Concepts Used

1. **JOINs**: Multiple table joins to combine related data
2. **Aggregation Functions**: SUM(), MAX(), COUNT() for data summarization
3. **GROUP BY**: Grouping data by dimensions (user, month, city, etc.)
4. **HAVING**: Filtering on aggregated results
5. **Window Functions**: ROW_NUMBER() for ranking within partitions
6. **CTEs (Common Table Expressions)**: Breaking complex queries into readable parts
7. **Date Functions**: YEAR(), MONTH() for time-based filtering
8. **UNION**: Combining multiple result sets
9. **Subqueries**: Finding maximum values per group

---

## How to Execute

### Database Compatibility

The original queries were written for **SQL Server**. If you're using a different database system, use the appropriate version:

- **SQL Server**: Use `02_Hotel_Queries.sql` and `04_Clinic_Queries.sql`
- **MySQL**: Use `02_Hotel_Queries_MySQL.sql` and `04_Clinic_Queries_MySQL.sql`
- **PostgreSQL**: Use `02_Hotel_Queries_PostgreSQL.sql` and `04_Clinic_Queries_PostgreSQL.sql`

### Common Database Setup Commands

#### MySQL
```sql
-- Run schema setup first
source 01_Hotel_Schema_Setup.sql;
source 03_Clinic_Schema_Setup.sql;

-- Run queries
source 02_Hotel_Queries_MySQL.sql;
source 04_Clinic_Queries_MySQL.sql;
```

#### PostgreSQL
```sql
-- Run schema setup first
\i 01_Hotel_Schema_Setup.sql
\i 03_Clinic_Schema_Setup.sql

-- Run queries
\i 02_Hotel_Queries_PostgreSQL.sql
\i 04_Clinic_Queries_PostgreSQL.sql
```

#### SQL Server
```sql
-- Run schema setup first
:r 01_Hotel_Schema_Setup.sql
:r 03_Clinic_Schema_Setup.sql

-- Run queries
:r 02_Hotel_Queries.sql
:r 04_Clinic_Queries.sql
```

### Online SQL Compilers
- **SQLiteOnline**: Use MySQL versions (SQLite has limited date functions)
- **DB Fiddle**: Choose your database system and use the appropriate version
- **SQLZoo**: Good for learning and testing queries

### Troubleshooting

#### Error: "ROW_NUMBER() function not recognized"
- **Cause**: Using SQL Server syntax in MySQL/PostgreSQL
- **Solution**: Use the database-specific version of the file

#### Error: "YEAR() function not recognized"
- **Cause**: Some online compilers don't support all date functions
- **Solution**: Use `EXTRACT(YEAR FROM date)` for PostgreSQL or `DATE_FORMAT(date, '%Y')` for MySQL

#### Error: "CTE (WITH clause) not supported"
- **Cause**: Older MySQL versions (< 8.0) don't support CTEs
- **Solution**: Use the MySQL version which uses subqueries instead of CTEs

#### Error: "Invalid column name" or "Unknown column"
- **Cause**: Schema not created or wrong database selected
- **Solution**: Ensure you run the schema setup files first

### Testing Your Setup

1. Create the tables using the schema files
2. Insert sample data
3. Run individual queries to verify they work
4. Check results against expected outputs

### Sample Expected Results

**Question 1 (Last booked room per user):**
```
user_id         room_no
21wrcxuy-67erfn rm-bhf9-aerjn
21wrcxuy-67erfn-2 rm-bhf9-aerjn
...
```

**Question 2 (November 2021 billing):**
```
booking_id      total_billing_amount
bk-22222-22hj   108.00
bk-33333-33hj   600.00
...
```

---

## Important Notes

- **Year Filter**: Change `WHERE YEAR(...) = 2021` to filter by different years
- **Sample Data**: The setup files include representative sample data for testing
- **Parameterization**: In production, consider parameterizing year values instead of hardcoding
- **Performance**: For large datasets, consider adding indexes on:
  - Foreign key columns
  - Date columns used in WHERE clauses
  - Group by columns

---

## Next Steps

- [ ] Spreadsheet analysis (Ticket_Analysis.xlsx)
- [ ] Time converter Python script
- [ ] String duplicate removal Python script

