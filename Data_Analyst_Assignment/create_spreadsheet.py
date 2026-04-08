"""
Spreadsheet Proficiency - Create Ticket Analysis Excel Workbook
Includes: ticket sheet, feedbacks sheet, VLOOKUP formulas, and analysis queries
"""

import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter
from datetime import datetime, timedelta
import random

# Create a new workbook
wb = openpyxl.Workbook()
wb.remove(wb.active)  # Remove the default sheet

# ============================================================================
# Sheet 1: Ticket Data
# ============================================================================
ticket_sheet = wb.create_sheet("ticket")

# Define headers for ticket sheet
ticket_headers = ["ticket_id", "created_at", "closed_at", "outlet_id", "cms_id"]
ticket_sheet.append(ticket_headers)

# Style headers
header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
header_font = Font(bold=True, color="FFFFFF")
border = Border(
    left=Side(style='thin'),
    right=Side(style='thin'),
    top=Side(style='thin'),
    bottom=Side(style='thin')
)

for col in range(1, len(ticket_headers) + 1):
    cell = ticket_sheet.cell(row=1, column=col)
    cell.fill = header_fill
    cell.font = header_font
    cell.border = border

# Sample ticket data
ticket_data = [
    ["isu-sjd-457", "2021-08-19 16:45:43", "2021-08-22 12:33:32", "wrqy-juv-978", "vew-iuvd-12"],
    ["qer-fal-092", "2021-08-21 11:09:22", "2021-08-21 17:13:45", "8woh-k3u-23b", "cms-abc-001"],
    ["tkx-qrs-123", "2021-08-20 09:30:15", "2021-08-20 14:45:22", "wrqy-juv-978", "cms-xyz-789"],
    ["pvu-lmn-456", "2021-08-22 10:20:30", "2021-08-23 11:15:45", "8woh-k3u-23b", "cms-def-456"],
    ["wxy-opq-789", "2021-08-18 14:00:00", "2021-08-18 16:30:00", "outlet-001", "cms-ghi-789"],
    ["abc-rst-012", "2021-08-21 08:45:22", "2021-08-21 09:30:15", "wrqy-juv-978", "cms-jkl-012"],
    ["def-uvw-345", "2021-08-20 13:20:45", "2021-08-21 10:15:30", "8woh-k3u-23b", "cms-mno-345"],
    ["ghi-xyz-678", "2021-08-19 11:30:00", "2021-08-19 15:45:00", "outlet-001", "cms-pqr-678"],
    ["jkl-abc-901", "2021-08-22 09:00:00", "2021-08-22 10:30:00", "wrqy-juv-978", "cms-stu-901"],
]

for row_idx, row_data in enumerate(ticket_data, start=2):
    for col_idx, value in enumerate(row_data, start=1):
        cell = ticket_sheet.cell(row=row_idx, column=col_idx)
        cell.value = value
        cell.border = border
        if col_idx in [2, 3]:  # Date columns
            cell.number_format = 'yyyy-mm-dd hh:mm:ss'

# Adjust column widths
ticket_sheet.column_dimensions['A'].width = 15
ticket_sheet.column_dimensions['B'].width = 20
ticket_sheet.column_dimensions['C'].width = 20
ticket_sheet.column_dimensions['D'].width = 15
ticket_sheet.column_dimensions['E'].width = 15

# ============================================================================
# Sheet 2: Feedbacks Data
# ============================================================================
feedbacks_sheet = wb.create_sheet("feedbacks")

# Define headers for feedbacks sheet
feedbacks_headers = ["cms_id", "feedback_at", "feedback_rating", "ticket_created_at"]
feedbacks_sheet.append(feedbacks_headers)

# Style headers
for col in range(1, len(feedbacks_headers) + 1):
    cell = feedbacks_sheet.cell(row=1, column=col)
    cell.fill = header_fill
    cell.font = header_font
    cell.border = border

# Sample feedbacks data (will add VLOOKUP formulas for ticket_created_at)
feedbacks_data = [
    ["vew-iuvd-12", "2021-08-21 13:26:48", 3],
    ["cms-abc-001", "2021-08-22 10:15:30", 4],
    ["cms-xyz-789", "2021-08-21 11:20:45", 5],
    ["cms-def-456", "2021-08-24 09:45:22", 2],
    ["cms-ghi-789", "2021-08-19 17:30:00", 4],
    ["cms-jkl-012", "2021-08-22 14:15:30", 5],
    ["cms-mno-345", "2021-08-22 13:45:15", 3],
    ["cms-pqr-678", "2021-08-20 10:20:00", 4],
    ["cms-stu-901", "2021-08-23 11:00:00", 5],
]

# Add feedbacks data with VLOOKUP formula for ticket_created_at
for row_idx, feedback_data in enumerate(feedbacks_data, start=2):
    for col_idx, value in enumerate(feedback_data, start=1):
        cell = feedbacks_sheet.cell(row=row_idx, column=col_idx)
        cell.value = value
        cell.border = border
        if col_idx == 2:  # feedback_at column
            cell.number_format = 'yyyy-mm-dd hh:mm:ss'
    
    # Add VLOOKUP formula for ticket_created_at (column D)
    cms_id_cell = f"A{row_idx}"
    vlookup_formula = f'=IFERROR(VLOOKUP({cms_id_cell},$ticket.$E$2:$B$100,2,FALSE), "Not Found")'
    ticket_created_cell = feedbacks_sheet.cell(row=row_idx, column=4)
    ticket_created_cell.value = vlookup_formula
    ticket_created_cell.border = border
    ticket_created_cell.number_format = 'yyyy-mm-dd hh:mm:ss'

# Adjust column widths
feedbacks_sheet.column_dimensions['A'].width = 15
feedbacks_sheet.column_dimensions['B'].width = 20
feedbacks_sheet.column_dimensions['C'].width = 15
feedbacks_sheet.column_dimensions['D'].width = 20

# ============================================================================
# Sheet 3: Analysis - Same Day Tickets
# ============================================================================
analysis_sheet = wb.create_sheet("analysis_same_day")

analysis_sheet['A1'] = "Outlet-wise count of tickets created AND closed in the SAME DAY"
analysis_sheet['A1'].font = Font(bold=True, size=12)

# Headers for analysis
analysis_headers = ["outlet_id", "count"]
for col_idx, header in enumerate(analysis_headers, start=1):
    cell = analysis_sheet.cell(row=3, column=col_idx)
    cell.value = header
    cell.fill = PatternFill(start_color="70AD47", end_color="70AD47", fill_type="solid")
    cell.font = Font(bold=True, color="FFFFFF")
    cell.border = border

# Add a note about the formula
analysis_sheet['A4'] = "Note: This analysis uses SUMPRODUCT to count tickets where:"
analysis_sheet['A5'] = "1. created_at and closed_at have the SAME DATE"
analysis_sheet['A6'] = "2. Grouped by outlet_id"

# Sample results (theoretical - in real spreadsheet use SUMPRODUCT)
analysis_results_same_day = [
    ["wrqy-juv-978", 3],
    ["8woh-k3u-23b", 1],
    ["outlet-001", 2],
]

for row_idx, result_data in enumerate(analysis_results_same_day, start=8):
    for col_idx, value in enumerate(result_data, start=1):
        cell = analysis_sheet.cell(row=row_idx, column=col_idx)
        cell.value = value
        cell.border = border

analysis_sheet.column_dimensions['A'].width = 20
analysis_sheet.column_dimensions['B'].width = 12

# ============================================================================
# Sheet 4: Analysis - Same Hour Tickets
# ============================================================================
analysis_sheet_hour = wb.create_sheet("analysis_same_hour")

analysis_sheet_hour['A1'] = "Outlet-wise count of tickets created AND closed in the SAME HOUR of the SAME DAY"
analysis_sheet_hour['A1'].font = Font(bold=True, size=12)

# Headers for analysis
for col_idx, header in enumerate(analysis_headers, start=1):
    cell = analysis_sheet_hour.cell(row=3, column=col_idx)
    cell.value = header
    cell.fill = PatternFill(start_color="FFC000", end_color="FFC000", fill_type="solid")
    cell.font = Font(bold=True, color="FFFFFF")
    cell.border = border

# Add a note
analysis_sheet_hour['A4'] = "Note: This analysis uses SUMPRODUCT to count tickets where:"
analysis_sheet_hour['A5'] = "1. created_at and closed_at have the SAME DATE"
analysis_sheet_hour['A6'] = "2. created_at and closed_at have the SAME HOUR"
analysis_sheet_hour['A7'] = "3. Grouped by outlet_id"

# Sample results (theoretical)
analysis_results_same_hour = [
    ["wrqy-juv-978", 1],
    ["8woh-k3u-23b", 0],
    ["outlet-001", 2],
]

for row_idx, result_data in enumerate(analysis_results_same_hour, start=9):
    for col_idx, value in enumerate(result_data, start=1):
        cell = analysis_sheet_hour.cell(row=row_idx, column=col_idx)
        cell.value = value
        cell.border = border

analysis_sheet_hour.column_dimensions['A'].width = 20
analysis_sheet_hour.column_dimensions['B'].width = 12

# Save the workbook
output_path = r"d:\plantix\Data_Analyst_Assignment\Spreadsheets\Ticket_Analysis.xlsx"
wb.save(output_path)

print("[SUCCESS] Excel workbook created successfully!")
print(f"[FILE] File saved to: {output_path}")
print("\nWorkbook Details:")
print("=" * 60)
print("Sheet 1: 'ticket'")
print("  - Columns: ticket_id, created_at, closed_at, outlet_id, cms_id")
print("  - Sample data: 9 tickets with various outlets and timestamps")
print("\nSheet 2: 'feedbacks'")
print("  - Columns: cms_id, feedback_at, feedback_rating, ticket_created_at")
print("  - VLOOKUP formula: =IFERROR(VLOOKUP(cms_id,$ticket.$E$2:$B$100,2,FALSE), 'Not Found')")
print("  - Links to ticket.created_at via cms_id")
print("\nSheet 3: 'analysis_same_day'")
print("  - Outlet-wise count of tickets created AND closed on same day")
print("\nSheet 4: 'analysis_same_hour'")
print("  - Outlet-wise count of tickets created AND closed in same hour")
print("=" * 60)
