WITH source_data AS (

    SELECT *
    FROM {{ source('carelife_raw', 'patients') }}

)

SELECT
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