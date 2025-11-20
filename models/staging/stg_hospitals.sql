    {{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'hospitals') }}

)

SELECT
	HOSPITAL_ID,
	HOSPITAL_NAME,
	CITY,
	SPECIALTY
FROM
    source_data