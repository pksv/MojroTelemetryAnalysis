from enum import StrEnum

class DatabaseLayer(StrEnum):
    BRONZE = 'telemetry_bronze_db'
    SILVER = 'telemetry_silver_db'
    GOLD = 'telemetry_gold_db'