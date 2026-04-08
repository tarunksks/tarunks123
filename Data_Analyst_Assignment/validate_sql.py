"""
SQL Query Validator - Test the syntax and logic of SQL queries
This script helps identify potential issues in the SQL queries before execution
"""

import re

def validate_sql_syntax(sql_file_path):
    """Basic validation of SQL queries for common issues"""

    print(f"\n{'='*60}")
    print(f"VALIDATING: {sql_file_path}")
    print(f"{'='*60}")

    try:
        with open(sql_file_path, 'r', encoding='utf-8') as file:
            content = file.read()

        # Split into individual queries (basic approach)
        queries = [q.strip() for q in content.split(';') if q.strip() and not q.strip().startswith('--')]

        print(f"Found {len(queries)} SQL statements to validate\n")

        issues_found = []

        for i, query in enumerate(queries, 1):
            if not query:
                continue

            print(f"Query {i}:")
            print(f"  Length: {len(query)} characters")

            # Check for common issues
            issues = []

            # Check for balanced parentheses
            if query.count('(') != query.count(')'):
                issues.append("Unbalanced parentheses")

            # Check for common SQL Server vs MySQL issues
            if 'TOP ' in query.upper() and 'LIMIT' not in query.upper():
                issues.append("Uses SQL Server 'TOP' - may need 'LIMIT' for MySQL")

            if 'ROW_NUMBER()' in query.upper():
                issues.append("Uses ROW_NUMBER() - ensure database supports window functions")

            if 'WITH ' in query.upper() and 'AS (' in query.upper():
                issues.append("Uses CTE (WITH clause) - ensure database version supports CTEs")

            # Check for date functions
            if 'YEAR(' in query.upper() or 'MONTH(' in query.upper():
                issues.append("Uses YEAR()/MONTH() functions - may need EXTRACT() for PostgreSQL")

            # Check for JOIN syntax
            if 'JOIN' in query.upper():
                if not any(keyword in query.upper() for keyword in ['INNER JOIN', 'LEFT JOIN', 'RIGHT JOIN', 'FULL JOIN', 'JOIN']):
                    issues.append("Uses old JOIN syntax - consider explicit JOIN type")

            # Check for GROUP BY with aggregate functions
            if 'GROUP BY' in query.upper():
                has_agg = any(agg in query.upper() for agg in ['SUM(', 'COUNT(', 'AVG(', 'MAX(', 'MIN('])
                if not has_agg:
                    issues.append("GROUP BY without aggregate functions")

            # Check for HAVING without GROUP BY
            if 'HAVING' in query.upper() and 'GROUP BY' not in query.upper():
                issues.append("HAVING clause without GROUP BY")

            if issues:
                print(f"  ⚠️  Issues found:")
                for issue in issues:
                    print(f"     - {issue}")
                issues_found.extend(issues)
            else:
                print("  ✅ No obvious syntax issues detected")

            # Show first 100 characters of query
            preview = query[:100] + "..." if len(query) > 100 else query
            print(f"  Preview: {preview}")
            print()

        if issues_found:
            print(f"⚠️  Total issues found: {len(issues_found)}")
            print("💡 Recommendations:")
            print("   - Check database compatibility")
            print("   - Test queries individually")
            print("   - Verify table/column names exist")
            print("   - Ensure proper permissions")
        else:
            print("✅ All queries passed basic validation")

    except FileNotFoundError:
        print(f"❌ File not found: {sql_file_path}")
    except Exception as e:
        print(f"❌ Error reading file: {e}")

def main():
    """Main validation function"""

    print("SQL QUERY VALIDATOR")
    print("This tool performs basic syntax and compatibility checks")
    print("For comprehensive testing, run queries against your database")

    # Validate all SQL files
    sql_files = [
        r"d:\plantix\Data_Analyst_Assignment\SQL\01_Hotel_Schema_Setup.sql",
        r"d:\plantix\Data_Analyst_Assignment\SQL\02_Hotel_Queries.sql",
        r"d:\plantix\Data_Analyst_Assignment\SQL\02_Hotel_Queries_MySQL.sql",
        r"d:\plantix\Data_Analyst_Assignment\SQL\02_Hotel_Queries_PostgreSQL.sql",
        r"d:\plantix\Data_Analyst_Assignment\SQL\03_Clinic_Schema_Setup.sql",
        r"d:\plantix\Data_Analyst_Assignment\SQL\04_Clinic_Queries.sql"
    ]

    for sql_file in sql_files:
        validate_sql_syntax(sql_file)

    print(f"\n{'='*60}")
    print("VALIDATION COMPLETE")
    print(f"{'='*60}")
    print("\nNext Steps:")
    print("1. Choose the appropriate SQL files for your database system")
    print("2. Create the database and tables using schema files")
    print("3. Run queries individually to test")
    print("4. Check results against expected outputs")
    print("5. Use database-specific tools for detailed error analysis")

if __name__ == "__main__":
    main()
