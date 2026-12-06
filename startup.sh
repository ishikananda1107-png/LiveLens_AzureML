#!/bin/bash
# Start Streamlit on the port provided by Azure App Service.
python -m streamlit run app.py --server.address 0.0.0.0 --server.port ${PORT:-8000} --server.headless true
