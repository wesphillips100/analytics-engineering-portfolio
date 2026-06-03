with source as (

select *
from {{source('raw', 'raw_neighbourhoods')}}
)

select *
from source