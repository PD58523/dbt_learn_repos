
  create or replace   view DEMO_DB.PUBLIC.raw_customers
  
  
  
  
  as (
    select * from demo_db.staging.raw_customers
  );

