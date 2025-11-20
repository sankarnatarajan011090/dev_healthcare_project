{{ config(materialized='table') }}
WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'patients') }}

)

SELECT
{{ dbt_utils.generate_surrogate_key([
        'PATIENT_ID',
        'FIRST_NAME',
        'LAST_NAME',
        'DATE_OF_BIRTH'
    ]) }} AS PATIENT_SK,
	PATIENT_ID,
	FIRST_NAME,
	LAST_NAME,
	DATE_OF_BIRTH,
	GENDER,
	PHONE,
	ADDRESS,
	INSURANCE
FROM
    source_data