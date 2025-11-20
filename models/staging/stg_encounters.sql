{{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'encounters') }}

)

SELECT
	ENCOUNTER_ID,
	PATIENT_ID,
	PRIMARY_PROVIDER_ID,
	HOSPITAL_ID,
	ENCOUNTER_DATE,
	ENCOUNTER_TYPE,
	LENGTH_OF_STAY,
	PATIENT_SATISFACTION
FROM
    source_data