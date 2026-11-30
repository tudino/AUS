from pathlib import Path
import pymongo
from fastapi import FastAPI, HTTPException, status
from book import Book
from db import collection, init_db


BASE_DIR = Path(__file__).resolve().parent
FRONTEND_DIR = BASE_DIR.parent / "frontend"

init_db()

app = FastAPI(title="Biblioteca de libros")

    
def _ignore_id(doc: dict) -> dict:
    doc.pop("_id", None)
    return doc


@app.get("/api/libros", status_code=status.HTTP_200_OK, response_model=list[Book])
async def list_books():
    cursor = collection.find({}).sort("titulo", pymongo.ASCENDING)
    return [_ignore_id(doc) for doc in cursor]


@app.post("/api/libros", status_code=status.HTTP_201_CREATED, response_model=Book)
async def create_book(book: Book):
    if collection.find_one({"id": book.id}):
        raise HTTPException(status.HTTP_409_CONFLICT, "El id ya existe")
    try:
        collection.insert_one(book.model_dump())
    except pymongo.errors.DuplicateKeyError:
        raise HTTPException(status.HTTP_409_CONFLICT, "El id ya existe")
    return book


@app.put("/api/libros/{book_id}", status_code=status.HTTP_200_OK, response_model=Book)
async def update_book(book_id: str, book: Book):
    existing = collection.find_one({"id": book_id})
    if existing is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "Libro no encontrado")
    if book.id != book_id and collection.find_one({"id": book.id}):
        raise HTTPException(status.HTTP_409_CONFLICT, "El id ya existe")
    try:
        collection.update_one({"id": book_id}, {"$set": book.model_dump()})
    except pymongo.errors.DuplicateKeyError:
        raise HTTPException(status.HTTP_409_CONFLICT, "El id ya existe")
    return book


@app.delete("/api/libros/{book_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_book(book_id: str):
    result = collection.delete_one({"id": book_id})
    if result.deleted_count == 0:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "Libro no encontrado")