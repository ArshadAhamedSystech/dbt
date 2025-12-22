{{
    config(
        materialized='incremental',
        unique_key='generalledgercode'
    )
}}

select * from {{ ref('gl') }}