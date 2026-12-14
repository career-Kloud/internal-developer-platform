from fastapi import FastAPI
from opentelemetry import trace
from opentelemetry.instrumentation.fastapi import FastAPIInstrumentor

app = FastAPI(title="GCP IDP Reference API", version="1.0.0")
tracer = trace.get_tracer("reference-api")

@app.get("/health/live")
def live():
    return {"status": "alive"}

@app.get("/health/ready")
def ready():
    return {"status": "ready"}

@app.get("/api/v1/greeting")
def greeting():
    with tracer.start_as_current_span("greeting-handler"):
        return {"message": "Hello from Backstage on GKE"}

FastAPIInstrumentor.instrument_app(app)
