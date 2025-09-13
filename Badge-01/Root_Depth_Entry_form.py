# Import python packages
import streamlit as st
from snowflake.snowpark.context import get_active_session

# Write directly to the app
st.title(":apple: Uncle Yer's Fruit Details :apple:")

st.write(
    """Enter fruit name and root depth code below."""
)

# Get the current credentials (Snowflake session)
session = get_active_session()

# Input fields
fn = st.text_input('Fruit Name:')
rdc = st.selectbox('Root Depth:', ['S', 'M', 'D'])

if st.button('Submit'):
    # Debug outputs
    # st.write(f'Fruit Name entered is {fn}')
    # st.write(f'Root Depth Code chosen is {rdc}')
    sql_insert = 'insert into garden_plants.fruits.fruits_details select \''+fn+'\',\''+rdc+'\''
    st.write(sql_insert)
    result = session.sql(sql_insert)
    st.write(result)

#     # Create SQL insert query
#     sql_insert = f"""
#         INSERT INTO garden_plants.fruit_details (fruit_name, root_depth_code)
#         VALUES ('{fn}', '{rdc}')
#     """

#     # Execute query
#     result = session.sql(sql_insert).collect()

#     # Show result
#     st.write("Insert successful:", result)
