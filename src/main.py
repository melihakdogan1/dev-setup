from fastapi import FastAPI

app = FastAPI(title="ProdromStaj API", version="0.1.0")


@app.get("/")
def read_root():
    return {"message": "Hello from FastAPI & Docker", "status": "active"}


@app.get("/health")
def health_check():
    return {"status": "ok"}
