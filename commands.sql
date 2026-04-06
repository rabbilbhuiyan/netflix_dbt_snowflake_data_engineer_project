--create virtual env
python -m virtualenv venv
venv\Scripts\activate

--install dbt and snowflake 
pip install dbt-snowflake==1.9.0

-- create a root dbt folder (to hold all meta information)
mkdir %userprofile%\.dbt 