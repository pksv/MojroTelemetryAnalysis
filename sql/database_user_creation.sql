CREATE USER project_user WITH PASSWORD 'password';

CREATE DATABASE telemetry_bronze_db OWNER project_user;
CREATE DATABASE telemetry_silver_db OWNER project_user;
CREATE DATABASE telemetry_gold_db OWNER project_user;

GRANT CONNECT ON DATABASE telemetry_bronze_db TO project_user;
GRANT CONNECT ON DATABASE telemetry_silver_db TO project_user;
GRANT CONNECT ON DATABASE telemetry_gold_db TO project_user;
GRANT USAGE, CREATE ON SCHEMA public TO project_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO project_user;

GRANT CREATE ON SCHEMA public TO project_user;

CREATE USER read_service_user WITH PASSWORD 'read';
GRANT CONNECT ON DATABASE telemetry_bronze_db TO read_service_user;
GRANT CONNECT ON DATABASE telemetry_silver_db TO read_service_user;
GRANT CONNECT ON DATABASE telemetry_gold_db TO read_service_user;
GRANT USAGE ON SCHEMA public TO read_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_service_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO read_service_user;

CREATE USER spark_service_user WITH PASSWORD 'spark';
GRANT CONNECT ON DATABASE telemetry_bronze_db TO spark_service_user;
GRANT CONNECT ON DATABASE telemetry_silver_db TO spark_service_user;
GRANT CONNECT ON DATABASE telemetry_gold_db TO spark_service_user;
GRANT USAGE, CREATE ON SCHEMA public TO spark_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO spark_service_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO spark_service_user;

GRANT CREATE ON SCHEMA public TO spark_service_user;