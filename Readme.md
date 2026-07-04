
## Project structure

Below is a concise view of the repository layout and the important files/directories you will interact with.

```
Readme.md
requirements.txt
data/
	Customers/
		customers.csv
	Drivers/
		drivers.csv
	TelemetryEvents/
        telemetry_events.parquet
	Trips/
		trips.csv
	Vehicles/
		vehicles.csv
spark_files/
    run_notebooks.ipynb
	bronze/
		bronze_layer.ipynb
	silver/
		customers_silver.ipynb
		drivers_silver.ipynb
		telemetry_silver.ipynb
		trips_silver.ipynb
		vehicles_silver.ipynb
	gold/
		fact_anomaly_events.ipynb
		fact_daily_vehicle_summary.ipynb
		fact_trip_summary.ipynb
utils/
	DatabaseLayer.py
	spark_postgres_conn.py
sql/
	database_user_creation.sql
```

Use the `spark_files/` notebooks to follow Bronze → Silver → Gold transformation examples, and `utils/` for small helper scripts.

## Quick start

1. Create or activate a Python virtual environment. activate it (macOS / Linux):

```bash
source env/bin/activate
```

2. Install any required packages (if you need to install):

```bash
pip install -r requirements.txt
```

3. Run `sql/database_user_creation.sql` in postgres sql

4. Add sample data files into the data as given structure

```
data/
	Customers/
		customers.csv
	Drivers/
		drivers.csv
	TelemetryEvents/
        telemetry_events.parquet
	Trips/
		trips.csv
	Vehicles/
		vehicles.csv
```

5. Open the notebook `spark_files/run_notebooks.ipynb` with Jupyter or VS Code and run the cells in order to reproduce ETL layers.

```bash
jupyter lab
```

## Data description

- `data/Customers/customers.csv` — customer records with demographics.
- `data/Drivers/drivers.csv` — driver registry.
- `data/Vehicles/vehicles.csv` — vehicle metadata.
- `data/Trips/trips.csv` — trip-level records (origin/destination, timestamps, durations).
- `data/telemetry_sample.csv` — sample telemetry events for vehicles.

Note: These files are small sample datasets intended for demonstrations and testing only.

## Notebooks / Layers

- Bronze: raw ingestion and simple cleanup (`spark_files/bronze/bronze_layer.ipynb`).
- Silver: cleaned, joined, or normalized tables (`spark_files/silver/`).
- Gold: aggregated facts and summary tables used for analytics (`spark_files/gold/`).

## Utilities

- `utils/DatabaseLayer.py`: lightweight helpers for writing results to a database.
- `utils/spark_postgres_conn.py`: example connection helper for Spark ↔ Postgres.