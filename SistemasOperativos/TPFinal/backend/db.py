import os
from dotenv import load_dotenv
from pymongo import MongoClient
from books_seeds import SEED_BOOKS

load_dotenv()

MONGO_URI = os.getenv("MONGO_URI", "mongodb://localhost:27017")
MONGO_DB = os.getenv("MONGO_DB", "books_store")
DB_COLLECTION = os.getenv("DB_COLLECTION", "books_collection")

client = MongoClient(MONGO_URI)
db = client[MONGO_DB]
collection = db[DB_COLLECTION]


def init_db():
    collection.create_index("id", unique=True)
    inserted = seed_books(collection)
    print(f"Se insertaron {inserted} libros iniciales.")


def seed_books(collection) -> int:
    """
    Inserta los libros iniciales solo si la colección está vacía.
    Devuelve la cantidad de documentos insertados (0 si ya había datos).
    """
    if collection.count_documents({}) > 0:
        return 0
    result = collection.insert_many(SEED_BOOKS, ordered=False)
    return len(result.inserted_ids)
