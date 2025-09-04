#Components
1. Hive Metastore
2. Postgres DB for Metastore
3. Metabase (on default H2 appDB)
4. Data setup container for creating Trino test tables

#To run
1. Run docker compose up -d
2. Metabase is accessible at localhost:3000 - set up a user
3. Connect to Trino on localhost:8080 (default user: admin / no password)

#To Do
- Clean up unecessary containers
- Streamline Metabase setup (precreate admin user)
