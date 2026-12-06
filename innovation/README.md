# Innovation: Live Interactive Dashboard

**Tool and Version Used:** Python 3.12, Streamlit (v1.30+), and the `oracledb` library.

## What it does
This dashboard connects live to the Oracle PDB to provide real-time insights for the library manager. It reads data directly from the database and displays KPIs (Total Books, Total Members, and Security Blocked Actions). It also displays a live security feed showing recent denied actions from the `AUDIT_LOG` table, proving that the Phase 6 triggers are working.

## How to connect it to the PDB
The application uses the `oracledb` Python library to establish a secure connection. 
- **Host:** 127.0.0.1
- **Port:** 1521
- **Service Name:** grpc_29728_shema_lib_db
- **User:** shema_admin

*(Note: In compliance with security rules, passwords are never committed to GitHub. The `app.py` script uses a placeholder `<your_password>` in the documentation. For the live demonstration, the local lab password is used).*

## How to run it
1. Ensure Python 3.12 is installed on the machine.
2. Open a terminal (Command Prompt) and install the required libraries:
   ```bash
   pip install streamlit oracledb pandas 
