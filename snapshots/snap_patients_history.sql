{% snapshot snap_patients_history %}

    -- Configure the snapshot settings
    {{config( target_schema='snapshots',            
    unique_key='patient_id',
                strategy='timestamp',
            updated_at='date_of_birth'
        )
    }}

    -- Select the source table you are tracking
    SELECT 
        patient_id,
        address,
        phone,
        insurance,
        date_of_birth -- This column is crucial for the 'timestamp' strategy
    FROM 
        {{ source('carelife_raw', 'patients') }}

{% endsnapshot %}
