{{ config(materialized = 'table')}}

WITH TRIPS as (
select
RIDE_ID,
RIDEABLE_TYPE,
date(try_TO_TIMESTAMP(started_at, 'YYYY-MM-DD HH24:MI:SS.FF3')) as trip_date ,
/*CASE 
        WHEN started_at IS NOT NULL AND started_at != '' THEN 
            TRY_TO_TIMESTAMP(started_at, 'YYYY-MM-DD HH24:MI:SS.FF3') 
        ELSE 
            NULL 
    END AS TRIP_DATE,*/
START_STATIO_ID AS START_STATION_ID,
END_STATION_ID,


TIMESTAMPDIFF(SECOND,try_TO_TIMESTAMP(started_at, 'YYYY-MM-DD HH24:MI:SS.FF3'),try_TO_TIMESTAMP(ended_at, 'YYYY-MM-DD HH24:MI:SS.FF3')) AS TRIP_DURATION_SECONDS

from {{ source('demo', 'bike') }}

)

select
* 
from TRIPS