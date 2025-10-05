from fastapi import FastAPI
app = FastAPI()
@app.get("/")
def root(): return {"status":"ok"}

Commit 17: src/api: add fastapi_app.py minimal app
