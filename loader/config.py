"""
Config for the loader
"""
import os
from dotenv import load_dotenv
from dataclasses import dataclass

load_dotenv()

@dataclass(frozen=True)
class Config:
    postgres_user: str
    postgres_password: str
    postgres_db: str
    port: int
    host: str
    chunk_size: int

def load_config() -> Config:
    return Config(
        postgres_user = os.environ["POSTGRES_USER"],
        postgres_password = os.environ["POSTGRES_PASSWORD"],
        postgres_db = os.environ["POSTGRES_DB"],
        port = int(os.environ.get("PORT", "5432")),
        host = os.environ["POSTGRES_HOST"],
        chunk_size = int(os.environ.get("CHUNK_SIZE", "20000"))
    )
