# LiveLens AI — Azure ML + Azure Web App

## What this project does
LiveLens AI uses the supplied YOLOv8 Nano model (`yolov8n.pt`) to detect objects in an uploaded image or a camera capture. It shows the annotated image, total detections, unique object types, and detection counts.

## Project files
- `app.py` — Streamlit application.
- `yolov8n.pt` — existing YOLOv8 Nano model.
- `requirements.txt` — Python packages.
- `startup.sh` — command used by Azure App Service to start Streamlit.

## Part A — Register the model in Azure Machine Learning
1. Open https://ml.azure.com and sign in.
2. Create or open an Azure Machine Learning workspace.
3. In the left menu, select **Models**.
4. Select **Register** → **From local files**.
5. Select **Unspecified type** (custom model).
6. Upload `yolov8n.pt`.
7. Give it the name `livelens-yolov8n` and select **Register**.

This creates a versioned model asset in your Azure ML workspace.

## Part B — Deploy the web application to Azure App Service
1. Open https://portal.azure.com.
2. Create a **Resource Group** (or use an existing one).
3. Create an **App Service**:
   - Publish: Code
   - Runtime stack: Python 3.11 (Linux)
   - Create a new App Service plan. A basic paid tier may be required for a continuously running app.
4. After creation, open the Web App → **Configuration** → **General settings**.
5. In **Startup Command**, enter:
   `bash startup.sh`
6. Save the setting.
7. Deploy this entire project folder as a ZIP using Azure CLI:

   First install Azure CLI, open a terminal in this folder, and sign in:
   `az login`

   Set the build setting:
   `az webapp config appsettings set --resource-group YOUR_RESOURCE_GROUP --name YOUR_WEB_APP_NAME --settings SCM_DO_BUILD_DURING_DEPLOYMENT=true`

   Deploy:
   `az webapp deploy --resource-group YOUR_RESOURCE_GROUP --name YOUR_WEB_APP_NAME --src-path LiveLens_AzureML.zip --type zip`

8. Wait for deployment to finish. Open the Web App's **Overview** page and select **Default domain**.

## Important note about the architecture
For a simple, quick deployment, the web app loads the same `yolov8n.pt` file included in this project. The Azure ML workspace separately stores/registers a versioned copy of that model. This is an Azure ML model-management + Azure App Service hosting workflow; it does **not** call an Azure ML managed online endpoint for each prediction.

If your assignment specifically requires predictions to run through an Azure ML online endpoint, that is a different integration step and requires creating the endpoint and connecting its URL/key to the web app.

## Run locally (optional)
Install packages with `pip install -r requirements.txt`, then run:
`streamlit run app.py`
