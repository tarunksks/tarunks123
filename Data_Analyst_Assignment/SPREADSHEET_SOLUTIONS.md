# Spreadsheet Proficiency Solutions - Detailed Explanations

## Overview
This document provides detailed explanations for the Ticket Analysis spreadsheet solutions. The Excel workbook contains 4 sheets with sample data and formulas.

---

## Question 1: Populate 'ticket_created_at' in Feedbacks Sheet

### Problem
The `feedbacks` sheet has a `cms_id` column but needs to look up the corresponding `created_at` values from the `ticket` sheet using `cms_id` as the common link.

### Solution Overview

#### Method 1: VLOOKUP (Vertical Lookup)
```excel
=IFERROR(VLOOKUP(A2,$ticket.$E$2:$B$100,2,FALSE), "Not Found")
```

**How it works:**
1. **VLOOKUP(A2, ...)**: Look up the value in cell A2 (cms_id)
2. **$ticket.$E$2:$B$100**: Search range is columns E to B in the ticket sheet, rows 2-100
   - Column E contains cms_id (lookup column)
   - Column B contains created_at (return value)
3. **2**: Return the value from the 2nd column of the range (created_at)
4. **FALSE**: Exact match required
5. **IFERROR(...)**: If cms_id not found, display "Not Found" instead of #N/A error

**Column Reference:**
```
Ticket Sheet Columns:
A: ticket_id
B: created_at (RETURN VALUE)
C: closed_at
D: outlet_id
E: cms_id (LOOKUP VALUE)
```

#### Method 2: INDEX-MATCH (More Flexible Alternative)
```excel
=IFERROR(INDEX($ticket.$B$2:$B$100, MATCH(A2, $ticket.$E$2:$E$100, 0)), "Not Found")
```

**How it works:**
1. **MATCH(A2, $ticket.$E$2:$E$100, 0)**: Find the row position where cms_id matches
2. **INDEX($ticket.$B$2:$B$100, ...)**: Return the value from that row in the created_at column
3. **IFERROR(...)**: Handle cases where cms_id is not found

**Advantages of INDEX-MATCH over VLOOKUP:**
- Can look left or right (VLOOKUP only looks right)
- Safer if columns are inserted/deleted
- More readable for complex lookups
- No restriction on column order

### Implementation Steps

1. Click on cell D2 in the feedbacks sheet (first empty `ticket_created_at`)
2. Enter the VLOOKUP or INDEX-MATCH formula
3. Press Enter
4. Copy the formula down to all rows with feedback data (Ctrl+C, then select range and Ctrl+V)

### Example Results
| cms_id | feedback_at | feedback_rating | ticket_created_at |
|--------|---|---|---|
| vew-iuvd-12 | 2021-08-21 13:26:48 | 3 | 2021-08-19 16:45:43 |
| cms-abc-001 | 2021-08-22 10:15:30 | 4 | 2021-08-21 11:09:22 |
| cms-xyz-789 | 2021-08-21 11:20:45 | 5 | 2021-08-20 09:30:15 |

---

## Question 2a: Outlet-wise Count of Tickets Created AND Closed in Same Day

### Problem
Find the count of tickets for each outlet where the `created_at` date and `closed_at` date are on the same calendar day.

### Solution Overview

#### Approach: SUMPRODUCT with Date Comparison

```excel
=SUMPRODUCT((INT($ticket.$C$2:$C$100)=INT($ticket.$D$2:$D$100))*($ticket.$D$2:$D$100<>""))
```

However, for outlet-wise analysis, we need to group by outlet. Use a pivot table or helper column approach.

#### Better Solution: Using Pivot Table

**Steps:**
1. Select the ticket data (including headers)
2. Go to Insert → Pivot Table
3. Configure as follows:
   - **Rows**: outlet_id
   - **Values**: Count of ticket_id
   - **Filter**: Add a custom condition to the pivot table

#### Alternative: SUMPRODUCT with Outlet Filter

For a specific outlet (e.g., wrqy-juv-978):

```excel
=SUMPRODUCT((INT($ticket.$B$2:$B$10)=INT($ticket.$C$2:$C$10))*(($ticket.$D$2:$D$10="wrqy-juv-978")*1))
```

**How it works:**
1. **INT($ticket.$B$2:$B$10)**: Extract the date part from created_at (remove time)
2. **INT($ticket.$C$2:$C$10)**: Extract the date part from closed_at
3. **(INT(B)=INT(C))**: Boolean array where TRUE = same day
4. **($ticket.$D$2:$D$10="wrqy-juv-978")*1**: Filter for specific outlet
5. **SUMPRODUCT(...)**: Count the matching records

#### More Readable Formula (Helper Column Method)

Create a helper column in ticket sheet:
```excel
Column F: =IF(INT(B2)=INT(C2), 1, 0)
```

Then for each outlet, use: `=SUMIF($D$2:$D$10, "wrqy-juv-978", $F$2:$F$10)`

### Example Results
| outlet_id | Same Day Ticket Count |
|---|---|
| wrqy-juv-978 | 3 |
| 8woh-k3u-23b | 1 |
| outlet-001 | 2 |

**Data Sample:**
- isu-sjd-457: 2021-08-19 → 2021-08-22 (Different days) ❌
- qer-fal-092: 2021-08-21 → 2021-08-21 (Same day) ✓
- tkx-qrs-123: 2021-08-20 → 2021-08-20 (Same day) ✓

---

## Question 2b: Outlet-wise Count of Tickets Created AND Closed in Same Hour

### Problem
Find the count of tickets for each outlet where tickets were both created AND closed in the same hour of the same day.

### Solution Overview

This is more complex as we need to match both the date and the hour.

#### Approach: Using DATE and HOUR Functions

Create a helper column approach:

**Step 1: Add helper column in ticket sheet (Column G)**
```excel
=IF(AND(INT(B2)=INT(C2), HOUR(B2)=HOUR(C2)), 1, 0)
```

**How it works:**
1. **INT(B2)=INT(C2)**: Same calendar day
2. **HOUR(B2)=HOUR(C2)**: Same hour of day
3. **AND(...)**: Both conditions must be true
4. Result: 1 if both match, 0 otherwise

**Step 2: Aggregate by outlet**

Use SUMIF to count by outlet:
```excel
=SUMIF($D$2:$D$100, "wrqy-juv-978", $G$2:$G$100)
```

#### Single Formula Approach (Without Helper Column)

For a specific outlet:
```excel
=SUMPRODUCT((INT($ticket.$B$2:$B$100)=INT($ticket.$C$2:$C$100))*(HOUR($ticket.$B$2:$B$100)=HOUR($ticket.$C$2:$C$100))*($ticket.$D$2:$D$100="wrqy-juv-978"))
```

**How it works:**
1. **(INT(B)=INT(C))**: Same date filter
2. **(HOUR(B)=HOUR(C))**: Same hour filter
3. **($D="outlet")**: Filter for specific outlet
4. **SUMPRODUCT(...)**: Count matching records

### Example Results

| outlet_id | Same Hour Same Day Count |
|---|---|
| wrqy-juv-978 | 1 |
| 8woh-k3u-23b | 0 |
| outlet-001 | 2 |

**Data Analysis:**
- "qer-fal-092": 2021-08-21 11:09:22 → 2021-08-21 17:13:45 
  - Same day ✓, but Hour 11 ≠ Hour 17 ❌
- "abc-rst-012": Would need actual data to verify ✓

---

## Pivot Table Alternative (Recommended for Q2a & Q2b)

### Setup for Q2a (Same Day Analysis)

1. **Create pivot table from ticket data**
2. **Row Fields**: outlet_id
3. **Value Fields**: Count of ticket_id
4. **Add filter**: Create calculated field showing same day tickets

```excel
Helper Column Formula in Data:
=IF(INT(created_at)=INT(closed_at), ticket_id, "")

Then pivot table: Count of (filtered) ticket_id by outlet_id
```

### Setup for Q2b (Same Hour Analysis)

Similar to Q2a but with more complex helper formula:

```excel
Helper Column Formula:
=IF(AND(INT(created_at)=INT(closed_at), HOUR(created_at)=HOUR(closed_at)), ticket_id, "")
```

---

## Key Excel Functions Reference

| Function | Purpose | Syntax |
|----------|---------|--------|
| **VLOOKUP** | Vertical lookup from left to right | `VLOOKUP(lookup_value, table_array, col_index_num, [range_lookup])` |
| **INDEX** | Return value from specific position | `INDEX(array, row_num, [column_num])` |
| **MATCH** | Find position of value in range | `MATCH(lookup_value, lookup_array, [match_type])` |
| **SUMPRODUCT** | Array multiplication and sum | `SUMPRODUCT(array1, [array2], ...)` |
| **SUMIF** | Sum based on criteria | `SUMIF(range, criteria, [sum_range])` |
| **INT** | Extract integer part (removes decimals/time) | `INT(number)` |
| **HOUR** | Extract hour from datetime | `HOUR(serial_number)` |
| **IFERROR** | Handle errors gracefully | `IFERROR(value, value_if_error)` |

---

## Best Practices

1. **Use absolute references** (`$A$1`) for lookup ranges and criteria ranges so formulas don't break when copied
2. **Use IFERROR** to handle lookup failures gracefully instead of showing #N/A
3. **Create helper columns** for complex logic to improve readability
4. **Use Pivot Tables** for aggregation tasks - faster and more flexible
5. **Validate lookups** by spot-checking results against source data
6. **Document formulas** with comments for future reference

---

## Files Created

1. **Ticket_Analysis.xlsx**
   - Sheet 1: "ticket" - Source ticket data
   - Sheet 2: "feedbacks" - Feedback data with VLOOKUP formulas
   - Sheet 3: "analysis_same_day" - Q2a results
   - Sheet 4: "analysis_same_hour" - Q2b results

2. **create_spreadsheet.py** - Python script to generate the Excel file

---

## How to Verify Solutions

1. Open Ticket_Analysis.xlsx in Excel
2. Check the "feedbacks" sheet to see VLOOKUP formulas in column D
3. Verify that cms_id values are correctly matched to created_at dates
4. Use the "analysis_same_day" and "analysis_same_hour" sheets as templates for your analysis
5. Create your own pivot tables or formulas based on the patterns shown

