# Deployment checklist

## Before deployment
- [ ] Library management approves the chatbot's name, purpose and disclaimer.
- [ ] Current approved library profile and service documents are added to `knowledge_base/`.
- [ ] No confidential or restricted documents are included.
- [ ] Gemini API key is created and stored only in Streamlit Secrets.
- [ ] Model availability and API billing/limits are checked for the API project.
- [ ] Test questions cover library hours, borrowing, digital services, referencing, literature reviews and AI literacy.
- [ ] Unsupported CVMA-specific facts are correctly refused rather than guessed.

## After deployment
- [ ] Test the public URL on desktop and mobile.
- [ ] Verify citations against the uploaded documents.
- [ ] Check Streamlit logs for errors.
- [ ] Confirm API key is not visible in the repository or interface.
- [ ] Publish a privacy notice and contact route.
- [ ] Assign a staff member to maintain the knowledge base.
- [ ] Review usage, costs, and answers periodically.

## Production hosting decision
For an official AAU service, obtain IT/security approval for institutional hosting or an approved cloud environment before relying on a public community-hosted deployment.
