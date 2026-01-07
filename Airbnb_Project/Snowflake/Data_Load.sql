Create or Replace database AIRBNB
Create or Replace Schema AIRBNB.staging

Create or replace STORAGE INTEGRATION my_integration
TYPE= External_stage
storage_provider=s3
Enabled=True
Storage_AWS_ROLE_ARN='arn:aws:iam::145805629089:role/airbnbrole'
STORAGE_ALLOWED_LOCATIONS = ('s3://projectairbnbnew/sourcedata/');

--"AWS": "STORAGE_AWS_IAM_USER_ARN_FROM_SNOWFLAKE"  
--"sts:ExternalId": "STORAGE_AWS_EXTERNAL_ID_FROM_SNOWFLAKE"

DESC INTEGRATION my_integration;

CREATE OR REPLACE FILE FORMAT csv_format
  TYPE = 'CSV' 
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1
  ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE;

  show FILE FORMATS;

CREATE OR REPLACE STAGE snowstage
  URL = 's3://projectairbnbnew/sourcedata/'
  STORAGE_INTEGRATION = my_integration
  FILE_FORMAT = csv_format;

LIST @snowstage

COPY INTO HOSTS
FROM @snowstage/hosts
FILE_FORMAT = csv_format

COPY INTO LISTINGS
FROM @snowstage/listings
FILE_FORMAT = csv_format

COPY INTO BOOKINGS
FROM @snowstage/bookings  
FILE_FORMAT = csv_format

select * from hosts
select * from listings
select * from bookings

  