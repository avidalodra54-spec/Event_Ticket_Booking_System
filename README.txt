EVENT TICKET BOOKING MANAGEMENT SYSTEM — SQL scripts
Original database name, six table definitions, sample data and stored procedure preserved.
SQL keywords are lowercase; string literals and existing identifiers keep their original case.

Use MySQL 8.0.16+ (CHECK enforcement). In MySQL Workbench connect to your server,
open each script in order, and execute. Run each error test independently.
01: create tables; run on a fresh EventBooking schema. No automatic database deletion.
02: insert all 60 sample records and inspect the six tables.
03: temporary customer INSERT/UPDATE/DELETE (returns to the original data).
04a / 04b: intentionally invalid statements; capture the two expected errors.
05: execute the 12 queries one at a time and capture each output BEFORE any committed booking.
Query 4 uses avg directly; query 5 uses SUM and arithmetic without ROUND. Their numeric display
may have more decimal places than the report. Query 5 still answers the original business question.
06: install the original booking procedure (select and run the entire file including delimiter).
07: commit one booking; availability 93 -> 90, counts 10/15/10 -> 11/16/11, revenue 70500 -> 76500.
08: rollback a failed booking; availability and counts stay unchanged.
09: intentionally invalid booking; capture rejection.
10a and 10b: use two independent connections. In A run START TRANSACTION and SELECT ... FOR UPDATE,
not COMMIT yet. In B run START TRANSACTION and SELECT ... FOR UPDATE; it waits. In A run COMMIT;
B then returns. In B run ROLLBACK. Do not execute these two files as entire scripts at once.

Optional substitutes: six alternatives, not part of the default 12. If using any one, replace its
business question, query type, SQL and output in the report accordingly.
The original Word document was not modified. No MySQL server is available in this environment;
reference SELECT results were checked with SQLite, not live MySQL. Intentional invalid operations
and stored procedure must be tested on your server. Do not present expected results as actual.
Run 07 only once on the initial data; rerunning it books more tickets. Auto-increment IDs may have gaps.
If restarting from scratch, back up any existing EventBooking database before manually removing it.
Rename the submission folder with your actual roll number, add your final PDF, and submit.
