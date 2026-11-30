from pydantic import BaseModel, ConfigDict, Field

class Book(BaseModel):
    model_config = ConfigDict(str_strip_whitespace=True)

    id: str = Field(..., min_length=1)
    titulo: str = Field(..., min_length=1)
    cantidad_paginas: int = Field(..., gt=0)
    editorial: str = Field(..., min_length=1)
    isbn: str = Field(..., min_length=1)
    costo: float = Field(..., ge=0)
