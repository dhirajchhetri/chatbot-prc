# Setup Guide - Quick Reference

## 🎯 Choose Your Installation Method

### Method 1: Automated Setup (Easiest)

**macOS/Linux:**
```bash
./setup.sh
```

**Windows:**
```bash
setup.bat
```

**What it does:**
- Detects your OS automatically
- Checks Python installation
- Checks/installs Ollama and llama2 model
- Creates virtual environment
- Installs all dependencies
- Creates .env configuration file

---

### Method 2: Docker (Most Isolated)

```bash
docker-compose up --build
```

**What it does:**
- Runs Ollama in a container
- Pulls llama2 model automatically
- Starts chatbot application
- Exposes on http://localhost:8501

**Useful commands:**
```bash
docker-compose up -d              # Start in background
docker-compose logs -f            # View logs
docker-compose down               # Stop services
docker-compose down -v            # Stop and remove data
docker-compose restart            # Restart services
```

---

### Method 3: Manual Setup (Full Control)

**Step 1: Install Ollama**
- macOS: Download from https://ollama.ai or `brew install ollama`
- Windows: Download installer from https://ollama.ai
- Linux: `curl -fsSL https://ollama.ai/install.sh | sh`

**Step 2: Pull Model**
```bash
ollama pull llama2
```

**Step 3: Create Virtual Environment**
```bash
# macOS/Linux
python3 -m venv venv
source venv/bin/activate

# Windows
python -m venv venv
venv\Scripts\activate
```

**Step 4: Install Dependencies**
```bash
pip install -r requirements.txt
```

**Step 5: Create .env File (Optional)**
```bash
cat > .env << EOF
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_key_here
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=llama2
EOF
```

---

## 🚀 Running the Chatbot

### If Using Automated/Manual Setup:

```bash
# 1. Activate virtual environment (if not already active)
source venv/bin/activate  # Mac/Linux
venv\Scripts\activate     # Windows

# 2. Run the chatbot
cd chatbot
streamlit run localama.py

# 3. Open browser to http://localhost:8501
```

### If Using Docker:

```bash
# Just visit http://localhost:8501
# (Services should already be running)
```

---

## 🔧 Common Issues & Solutions

### Issue: "Ollama not found"
**Solution:**
- Install Ollama from https://ollama.ai
- Or use Docker method (Ollama not required locally)

### Issue: "Port 8501 already in use"
**Solution:**
```bash
# Change port
streamlit run localama.py --server.port 8502

# Or in Docker, edit docker-compose.yml:
# ports: "8502:8501"
```

### Issue: "Model not found"
**Solution:**
```bash
# Local installation
ollama pull llama2

# Docker installation
docker-compose exec ollama ollama pull llama2
```

### Issue: "Permission denied" (Mac/Linux)
**Solution:**
```bash
chmod +x setup.sh
./setup.sh
```

### Issue: Slow responses
**Solution:**
- Close other applications
- Use a smaller model (llama2:7b)
- Ensure adequate RAM (8GB minimum, 16GB recommended)

---

## 📊 Quick Comparison

| Feature | Automated | Docker | Manual |
|---------|-----------|--------|--------|
| Setup Time | 2-5 min | 5-10 min | 5-10 min |
| Difficulty | ⭐ Easy | ⭐⭐ Medium | ⭐⭐⭐ Hard |
| Ollama Required | Yes | No | Yes |
| Best For | Quick start | Production | Learning |

---

## 🎓 What's Included

```
Updated-Langchain/
├── chatbot/
│   └── localama.py        # Main application
├── setup.sh               # Mac/Linux auto setup
├── setup.bat              # Windows auto setup
├── Dockerfile             # Container definition
├── docker-compose.yml     # Multi-container orchestration
├── .dockerignore          # Docker ignore rules
├── requirements.txt       # Python dependencies
└── README.md             # Full documentation
```

---

## 💡 Pro Tips

1. **Use Docker** if you don't want to install Ollama locally
2. **Use Automated Setup** for quickest local installation
3. **Enable LangSmith** to debug and monitor conversations
4. **Try different models**: `mistral`, `codellama`, `neural-chat`
5. **Check logs** if something goes wrong:
   - Docker: `docker-compose logs -f`
   - Local: Check terminal output

---

## 🆘 Need Help?

1. Check the main README.md for detailed documentation
2. Review the Troubleshooting section
3. Check Ollama documentation: https://ollama.ai/
4. Check LangChain documentation: https://python.langchain.com/
5. Open an issue in the repository

---

**Happy Chatting! 🤖💬**

