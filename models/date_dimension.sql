with cte as (
    select 
        started_at, 
        date(to_timestamp(started_at)) as date_started_at, 
        hour(to_timestamp(started_at)) as hour_started_at,
        {{day_type('started_at')}} as day_type,
        {{season('started_at')}} as season,
    from
    {{ source('demo','bike') }}
)
select * from cte