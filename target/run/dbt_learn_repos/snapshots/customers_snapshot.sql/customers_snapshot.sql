
      
  
    

create or replace transient table DEMO_DB.snapshots.customers_snapshot
    
    
    
    
    

    as (
    

    select *,
        md5(coalesce(cast(customer_id as varchar ), '')
         || '|' || coalesce(cast(updated_at as varchar ), '')
        ) as dbt_scd_id,
        updated_at as dbt_updated_at,
        updated_at as dbt_valid_from,
        
  
  coalesce(nullif(updated_at, updated_at), null)
  as dbt_valid_to
from (
        

  select * from DEMO_DB.PUBLIC.raw_customers
    ) sbq



    )
;


  
  