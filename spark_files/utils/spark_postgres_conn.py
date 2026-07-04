import os
os.environ["SPARK_SUBMIT_OPTS"] = "-Djava.security.manager=allow"

from pyspark.sql import SparkSession
from utils.DatabaseLayer import DatabaseLayer

class Connection:
    _spark_instance = None


    def connect(self, layer:DatabaseLayer, forceCreate:bool = False):
        if forceCreate:
            if Connection._spark_instance is not None:
                Connection._spark_instance.stop()
            Connection._spark_instance = None

        if Connection._spark_instance is None:
            Connection._spark_instance = SparkSession.builder \
                .appName("PostgresConnection") \
                .config("spark.jars.packages", "org.postgresql:postgresql:42.7.3") \
                .config("spark.sql.legacy.parquet.nanosAsLong", "true") \
                .getOrCreate()
        
        db_url = f"jdbc:postgresql://localhost:5432/{layer}"
        db_properties = {
            "user": "spark_service_user",
            "password": "spark",
            "driver": "org.postgresql.Driver"
        }

        return {
            "spark": Connection._spark_instance,
            "db_url": db_url,
            "db_properties": db_properties
        }
        
    
    def getDbUrl(self, layer:DatabaseLayer):
        return f"jdbc:postgresql://localhost:5432/{layer}"