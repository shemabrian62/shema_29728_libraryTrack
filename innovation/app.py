import streamlit as st
import oracledb
import pandas as pd

# 1. Page Setup
st.set_page_config(page_title="Library Dashboard", layout="wide")
st.title("📚 Smart Library Dashboard")
st.write("Live connection to Oracle PDB: grpc_29728_shema_lib_db")

# 2. Connect to Oracle Database
try:
    connection = oracledb.connect(
        user="shema_admin",
        password="shema",
        dsn="127.0.0.1:1521/grpc_29728_shema_lib_db"
    )
    
    # 3. Fetch Data (KPIs)
    cursor = connection.cursor()
    
    # Total Books
    cursor.execute("SELECT COUNT(*) FROM BOOK")
    total_books = cursor.fetchone()[0]
    
    # Total Members
    cursor.execute("SELECT COUNT(*) FROM MEMBER")
    total_members = cursor.fetchone()[0]
    
    # Denied Attempts (Security)
    cursor.execute("SELECT COUNT(*) FROM AUDIT_LOG WHERE result = 'DENIED'")
    denied_attempts = cursor.fetchone()[0]

    # 4. Display KPIs in Columns
    col1, col2, col3 = st.columns(3)
    col1.metric("Total Books in Library", total_books)
    col2.metric("Total Members", total_members)
    col3.metric("🚨 Security Blocked Actions", denied_attempts)

    # 5. Display a Table of Denied Logs
    st.subheader("🛡️ Recent Denied Security Attempts")
    cursor.execute("SELECT user_name, table_name, TO_CHAR(action_date, 'YYYY-MM-DD HH24:MI') as action_time FROM AUDIT_LOG WHERE result = 'DENIED' ORDER BY action_date DESC")
    rows = cursor.fetchall()
    if rows:
        df = pd.DataFrame(rows, columns=["User", "Table", "Date/Time"])
        st.dataframe(df, use_container_width=True)
    else:
        st.info("No denied attempts yet.")

    connection.close()
    
except Exception as e:
    st.error(f"Connection failed: {e}")