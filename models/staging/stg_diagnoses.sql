{{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'diagnoses') }}

)

SELECT
	DIAGNOSIS_ID,
	ENCOUNTER_ID,
	PATIENT_ID,
	DIAGNOSIS_CODE,
	DESCRIPTION,
	DIAGNOSIS_DATE
FROM
    source_data