# HW03

## Q01

- 20,332,093

## Q02

- 0 MB for the External Table and 155.12 MB for the Materialized Table

## Q03

- BigQuery is a columnar database, and it only scans the specific columns requested in the query. Querying two columns (PULocationID, DOLocationID) requires reading more data than querying one column (PULocationID), leading to a higher estimated number of bytes processed.

## Q04

- 8,333

## Q05

- Partition by tpep_dropoff_datetime and Cluster on VendorID

## Q06

- 310.24 MB for non-partitioned table and 26.84 MB for the partitioned table

## Q07

- GCP Bucket

## Q08

- False

## Q09

- 0B, because the query can be answered entirely from the metadata of the materialized table.
