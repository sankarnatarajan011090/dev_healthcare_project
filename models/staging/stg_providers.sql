{{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'providers') }}

)

SELECT
	PROVIDER_ID,
	PROVIDER_NAME,
	SPECIALTY,
	HOSPITAL_ID
FROM
    source_data