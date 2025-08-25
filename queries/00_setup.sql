-- Treat CSVs as tables via views (DuckDB)
CREATE OR REPLACE VIEW customers AS
SELECT * FROM read_csv_auto('data/customers.csv', header=true);

CREATE OR REPLACE VIEW orders AS
SELECT * FROM read_csv_auto('data/orders.csv', header=true);

CREATE OR REPLACE VIEW events AS
SELECT * FROM read_csv_auto('data/events.csv', header=true);
