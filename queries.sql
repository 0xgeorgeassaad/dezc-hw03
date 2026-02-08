CREATE SCHEMA IF NOT EXISTS `academic-pillar-484707-q8.ny_dataset`;

CREATE OR REPLACE EXTERNAL TABLE `academic-pillar-484707-q8.ny_dataset.external_yellow_tripdata`
OPTIONS (
  format = 'PARQUET',
  uris = ['gs://academic-pillar-484707-q8-dezoomcamp_hw3_2025/yellow_tripdata_2024-*.parquet']
);

CREATE OR REPLACE TABLE academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned AS
SELECT * FROM academic-pillar-484707-q8.ny_dataset.external_yellow_tripdata;

SELECT DISTINCT(PULocationID)
FROM academic-pillar-484707-q8.ny_dataset.external_yellow_tripdata;

SELECT DISTINCT(PULocationID)
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned;


SELECT PULocationID
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned;

SELECT PULocationID, DOLocationID 
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned;


SELECT COUNT(*)
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned
WHERE fare_amount=0;

CREATE OR REPLACE TABLE academic-pillar-484707-q8.ny_dataset.yellow_tripdata_partitioned_clustered
PARTITION BY DATE(tpep_pickup_datetime)
CLUSTER BY VendorID AS
SELECT * FROM academic-pillar-484707-q8.ny_dataset.external_yellow_tripdata;


SELECT DISTINCT(VendorID)
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned 
WHERE DATE(tpep_pickup_datetime) BETWEEN '2024-03-01' AND '2024-03-15';

SELECT DISTINCT(VendorID)
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_partitioned_clustered
WHERE DATE(tpep_pickup_datetime) BETWEEN '2024-03-01' AND '2024-03-15';


SELECT Count(*)
FROM academic-pillar-484707-q8.ny_dataset.yellow_tripdata_non_partitioned;
