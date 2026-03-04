import psycopg2
from config import load_config
config = load_config()
connection_string = f"postgresql://{config.postgres_user}:{config.postgres_password}@{config.host}:{config.port}/{config.postgres_db}"
conn = psycopg2.connect(connection_string)
cur = conn.cursor()
cur.execute("SELECT 1;")
result = cur.fetchone()
print(result)