# Manual QA database validation cases

All data and expectations here are **fictional demo examples**.

| Test ID | Scenario / request | SQL verification | Expected |
|---|---|---|---|
| DB-01 | Student 1 profile details saved | Q1 | Asha Rao; asha@example.test |
| DB-02 | Requirement 101 submitted as completed | Q2 | Asha Rao, Orientation, Completed |
| DB-03 | Filter pending records | Q3 | Requirement IDs 102 and 105 |
| DB-04 | Summary count by status | Q4 | Completed 2, In Progress 1, Pending 2 |
| DB-05 | Students with multiple requirements | Q5 | Student IDs 1 and 2 |
| DB-06 | Records without scores | Q6 | IDs 102, 104 and 105 |
| DB-07 | Average for completed only | Q7 | 91.5 |
| DB-08 | Convert stored status for report | Q8 | Done / Not Started / Working labels |
| DB-09 | Active student mapping | Q9 | Requirements 101, 102, 103 and 104 |
| DB-10 | No orphan requirements | Q10 | orphan_count = 0 |

## Negative scenarios to practice safely
- Duplicate student IDs should be rejected by the primary key.
- Duplicate email addresses should be rejected by UNIQUE.
- A missing student name (real SQL NULL) should be rejected by NOT NULL.
- An invalid requirement status should be rejected by CHECK in MySQL 8.0.16+.
- A requirement with a nonexistent student ID should be rejected by its FOREIGN KEY.

Do negative INSERT experiments **only in a disposable local database** and never in production. The main validation script intentionally contains read-only SELECT queries.
