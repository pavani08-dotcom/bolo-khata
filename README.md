# बोलो खाता (Bolo Khata) 🎙️
### Voice-First Credit Ledger (Udhaar Khata) for Kirana Shopkeepers in India
> **Build for Bharat Hackathon** | Theme: *Livelihoods and Small Business*

---

## 📌 Problem Context
Small kirana shopkeepers in India give goods on credit all day, relying on paper bahi-khata notebooks. During rush hours, entries are missed, forgotten, or wrongly recorded, causing substantial monthly revenue leakages. Existing digital ledger apps require English keyboards, typing, and complex multi-level menus—which shopkeepers aged 25–60 running high-traffic counters cannot afford to use while a customer is waiting.

**Bolo Khata** solves this by making voice the primary interface:
- **Zero typing needed**: Simply tap the giant mic and say *"Ramesh ko 340 rupaye udhaar"* or *"Lakshmi ne 200 diye"*.
- **Multilingual & Mixed Speech**: Understands Hindi, Telugu, Tamil, and English—including code-mixed phrases and native spoken number words (*"teen sau chalis"*, *"rendu nooru"*, etc.).
- **Human confirmation loop**: Reads the entry back aloud and listens for a simple *"Haan / Avunu / Aama / Yes"*. Nothing is ever saved without an explicit voice confirmation.
- **Fail-safe redundancy**: Includes 6-second re-prompts, fuzzy name disambiguation (*"Ramesh or Rakesh?"*), double-confirmation for transactions > ₹5,000, 2-strike fallback to a large-button keypad, and one-tap WhatsApp payment reminders.

---

## 🐳 One-Command Docker Setup
You can run the entire application with a single command:
```bash
docker compose up
```
Or with standard Docker:
```bash
docker build -t bolo-khata .
docker run -p 8080:80 bolo-khata
```
Then visit: **`http://localhost:8080`**

---

## 🚀 Quick Start (Running Locally on Windows)

The Web Speech API requires either `localhost` or an `https://` secure context to access the microphone without security blocks.

### Step 1: Open Terminal in Project Directory
Open **PowerShell** or **Command Prompt** in the folder containing `index.html`:
```powershell
cd "c:\Users\rangu\OneDrive\Desktop\SCALER"
```

### Step 2: Start a Local Server
Run Python's built-in HTTP server:
```powershell
python -m http.server 8000
```
*(If you have Node.js installed, you can alternatively run: `npx serve .`)*

### Step 3: Open in Google Chrome
Open Google Chrome and navigate to:
```
http://localhost:8000
```
Allow microphone permissions when prompted by Chrome.

---

## 🌐 Free Instant Deployment Guide

To test or demo directly on an Android mobile phone or share with hackathon judges, deploy for free via HTTPS in under 2 minutes:

### Option A: Netlify Drop (Fastest - 30 seconds)
1. Go to [https://app.netlify.com/drop](https://app.netlify.com/drop).
2. Drag and drop the folder containing `index.html`.
3. Netlify will immediately provide a free live HTTPS URL (e.g., `https://bolo-khata.netlify.app`).
4. Open the link on Android Chrome!

### Option B: GitHub Pages (Free & Public Repo)
1. Create a new public GitHub repository named `bolo-khata`.
2. Push your code:
   ```bash
   git init
   git add .
   git commit -m "Initial Bolo Khata prototype"
   git branch -M main
   git remote add origin https://github.com/<YOUR_USERNAME>/bolo-khata.git
   git push -u origin main
   ```
3. On GitHub, navigate to **Settings** > **Pages**.
4. Under **Branch**, select `main` and root `/`, then click **Save**.
5. Your live app is accessible at `https://<YOUR_USERNAME>.github.io/bolo-khata/` within 60 seconds.

---

## 📱 Browser & Device Requirements
- **Recommended Browser**: Google Chrome (Desktop or Android) or Microsoft Edge.
- **Microphone Access**: Must be allowed when prompted.
- **Speech Engines**:
  - Speech Recognition: Native Web Speech API (`webkitSpeechRecognition`).
  - Speech Synthesis: Native `speechSynthesis` with regional voices (`hi-IN`, `te-IN`, `ta-IN`, `en-IN`).
  - Audio Fallback: Built-in Web Audio API tone synthesizer activates automatically if regional speech synthesis voices are missing.

---

## ⚠️ Known Limits & Edge Cases Handled
1. **No Backend / Zero Secret Keys**: Runs 100% client-side using `localStorage` for zero-setup, zero-cost operation.
2. **Offline Recognition**: Web Speech recognition in Chrome typically routes voice packets through Google's cloud speech models for high accuracy with Indian regional accents. A stable internet connection is recommended during voice recognition.
3. **Ambient Background Clutter**: If the market is too loud and recognition fails twice in a row, the app automatically switches to the high-contrast **Tap-Only Keypad Mode**.
