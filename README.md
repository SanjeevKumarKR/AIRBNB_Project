This project implements a complete end-to-end data engineering pipeline for Airbnb data. 
The pipeline processes Airbnb listings, bookings, and hosts data through a medallion architecture (Bronze → Silver → Gold), 
implementing incremental loading, slowly changing dimensions (SCD Type 2), and creating analytics-ready datasets.

Technology Stack:
1.Cloud Data Warehouse: Snowflake
2.Transformation Layer: dbt (Data Build Tool)
3.Cloud Storage: AWS S3 (implied)
4.Key dbt Features:
  ->Incremental models
  ->Snapshots (SCD Type 2)
  ->Custom macros
  ->Jinja templating
  
Data Model:
1.Bronze Layer (Raw Data)
  Raw data ingested from staging with minimal transformations:
  ->bronze_bookings - Raw booking transactions
  ->bronze_hosts - Raw host information
  ->bronze_listings - Raw property listings
2.Silver Layer (Cleaned Data)
  Cleaned and standardized data:
  ->silver_bookings - Validated booking records
  ->silver_hosts - Enhanced host profiles with quality metrics
  ->silver_listings - Standardized listing information with price categorization
3.Gold Layer (Analytics-Ready)
  Business-ready datasets optimized for analytics:
  ->obt (One Big Table) - Denormalized fact table joining bookings, listings, and hosts
  ->fact - Fact table for dimensional modeling
  ->Ephemeral models for intermediate transformations
4.Snapshots (SCD Type 2)
  Slowly Changing Dimensions to track historical changes:
  ->dim_bookings - Historical booking changes
  ->dim_hosts - Historical host profile changes
  ->dim_listings - Historical listing changes
