{{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'prescriptions') }}

)

SELECT
	PRESCRIPTION_ID,
	ENCOUNTER_ID,
	PATIENT_ID,
	MEDICATION,
	DOSE,
	START_DATE,
	END_DATE,
	PRESCRIBED_BY
FROM
    source_data