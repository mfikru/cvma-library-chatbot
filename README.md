# CVMA Library AI Assistant

A Streamlit web application for Addis Ababa University College of Veterinary Medicine and Agriculture (CVMA) Library and Technology Services. It supports both:

1. CVMA-specific questions grounded in approved documents stored in `knowledge_base/`.
2. General academic and research questions answered by Google Gemini.

## Features

- Mobile-friendly Streamlit chat interface
- Google Gemini API integration
- PDF, DOCX, TXT and Markdown knowledge-base ingestion
- Page-aware PDF extraction
- TF-IDF document retrieval
- Source filenames and page references
- Clear fallback when CVMA-specific information is not verified
- No hard-coded API keys

## 1. Prepare the knowledge base

Place approved CVMA Library documents in `knowledge_base/`. Supported formats are PDF, DOCX, TXT and MD. The folder currently contains only instructions, not invented CVMA policies or facts.

Use current, approved information. Do not upload confidential student records, passwords, private research, restricted documents or other sensitive material.

## 2. Create a Gemini API key

Create an API key in [Google AI Studio](https://aistudio.google.com/apikey).

The application defaults to `gemini-3.8-flash`. You can change the model by setting the `GEMINI_MODEL` environment variable if needed and available for your API account. See the official [Gemini model documentation](https://ai.google.dev/gemini-api/docs/models).

## 3. Run locally

Python 3.11 or 3.12 is recommended.

```bash
python -m venv .venv
```

Windows:
```bash
.venv\\Scripts\\activate
```

macOS/Linux:
```bash
source .venv/bin/activate
```

Install dependencies:
```bash
pip install -r requirements.txt
```

Set the API key.

Windows PowerShell:
```powershell
$env:GEMINI_API_KEY="YOUR_API_KEY"
```

macOS/Linux:
```bash
export GEMINI_API_KEY="YOUR_API_KEY"
```

Run:
```bash
streamlit run app.py
```

## 4. Deploy on Streamlit Community Cloud

1. Create a GitHub repository, for example `cvma-library-ai-assistant`.
2. Upload `app.py`, `requirements.txt`, `.gitignore`, `.streamlit/config.toml`, and the approved files in `knowledge_base/`.
3. Do not upload `.streamlit/secrets.toml`, `.env`, or API keys.
4. Open [Streamlit Community Cloud](https://share.streamlit.io/) and sign in with GitHub.
5. Select **Create app** and choose your repository, branch (`main`), and main file (`app.py`).
6. Open the app's **Advanced settings / Secrets** field and add:

```toml
GEMINI_API_KEY = "YOUR_GEMINI_API_KEY"
GEMINI_MODEL = "gemini-3.8-flash"
```

7. Deploy the app. Streamlit will provide a public `streamlit.app` URL.

Official instructions: https://docs.streamlit.io/deploy/streamlit-community-cloud/deploy-your-app

## 5. Updating library information

To update the chatbot's knowledge base:

1. Obtain approval for the new or revised document.
2. Add it to `knowledge_base/` in GitHub.
3. Commit and push the change.
4. Wait for Streamlit Community Cloud to redeploy the app.
5. Test questions against the revised content.

Do not treat this public chatbot as an official policy source until the Library has reviewed and approved its knowledge base and answers.

## Important limitations and production considerations

- Streamlit Community Cloud is convenient for a public prototype or low-risk pilot. For an official university service, AAU should assess institutional hosting, access controls, uptime, backups, privacy, data protection, and API procurement first.
- The app does not connect to Koha, DSpace, student information systems, subscription databases or university authentication. Those require separate authorized integrations.
- PDF extraction works for text-based PDFs. Scanned PDFs require OCR before their content can be searched.
- Current version uses TF-IDF retrieval, which is a lightweight baseline. For larger multilingual collections, replace it with a tested embedding/vector search pipeline.
- Questions and retrieved document excerpts are sent to the Gemini API for generation. Review Google's API data-use terms and AAU's data governance requirements before uploading institutional materials.
- Never expose API keys in source code or public GitHub repositories.
- Add a usage policy, contact details, institutional disclaimer and accessibility review before public launch.
