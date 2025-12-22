{% snapshot cdc %}
    {{
        config(
            unique_key='generalledgercode',
            strategy='check',
            check_cols = ['gltype','currency']
        )
    }}

    select * from {{ ref('gl') }}
 {% endsnapshot %}