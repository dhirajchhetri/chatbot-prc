# LangChain Ollama Chatbot

A simple and efficient chatbot implementation using LangChain with Ollama's Llama2 model. This chatbot runs entirely locally, providing privacy and offline capabilities.

## ⚡ Quick Start

**Option 1 - Automated (Recommended):**
```bash
git clone <repo-url> && cd Updated-Langchain
./setup.sh  # Mac/Linux
setup.bat   # Windows
```

**Option 2 - Docker:**
```bash
git clone <repo-url> && cd Updated-Langchain
docker-compose up --build
# Visit http://localhost:8501
```

## 🌟 Features

- **Local LLM**: Uses Ollama's Llama2 model running on your machine
- **Interactive UI**: Streamlit-based web interface for easy interaction
- **LangChain Integration**: Leverages LangChain for prompt management and output parsing
- **LangSmith Tracing**: Built-in support for monitoring and debugging with LangSmith (optional)
- **Privacy-First**: All processing happens locally on your machine
- **Automated Setup**: One-command installation scripts for Mac, Linux, and Windows
- **Docker Support**: Fully containerized deployment option
- **Cross-Platform**: Works on macOS, Linux, and Windows

## 📁 Project Structure

```
Updated-Langchain/
├── chatbot/
│   └── localama.py           # Local Llama2 chatbot with Ollama
├── setup.sh                  # Automated setup script (Mac/Linux)
├── setup.bat                 # Automated setup script (Windows)
├── Dockerfile                # Docker container configuration
├── docker-compose.yml        # Multi-container Docker setup
├── .dockerignore             # Docker ignore rules
├── requirements.txt          # Project dependencies
├── .env.example              # Environment variables template
├── LICENSE
└── README.md
```

## 🚀 Getting Started

You have **three options** to run this chatbot: **Automated Setup**, **Manual Installation**, or **Docker**.

### Option 1: 🤖 Automated Setup (Recommended)

The easiest way to get started! The setup script will automatically detect your OS, check prerequisites, create a virtual environment, and install all dependencies.

#### For macOS/Linux:

```bash
# Clone the repository
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain

# Run the automated setup script
chmod +x setup.sh
./setup.sh
```

#### For Windows:

```bash
# Clone the repository
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain

# Run the automated setup script
setup.bat
```

The script will:
- ✅ Detect your operating system
- ✅ Check Python installation (3.8+ required)
- ✅ Check if Ollama is installed
- ✅ Pull the llama2 model automatically
- ✅ Create a virtual environment
- ✅ Install all required dependencies
- ✅ Create a template `.env` file

---

### Option 2: 📦 Manual Installation

If you prefer manual control or the automated script doesn't work:

#### Prerequisites

1. **Python 3.8 or higher**
2. **Ollama**: Install Ollama from [https://ollama.ai/](https://ollama.ai/)
   - **macOS**: Download from website or use `brew install ollama`
   - **Windows**: Download installer from website
   - **Linux**: `curl -fsSL https://ollama.ai/install.sh | sh`
3. **Llama2 Model**: Pull the model after installing Ollama:
   ```bash
   ollama pull llama2
   ```

#### Installation Steps

1. Clone the repository:
```bash
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain
```

2. Create and activate virtual environment:

**macOS/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

**Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. (Optional) Create a `.env` file for LangSmith tracing:
```env
# LangSmith Configuration (Optional)
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key_here

# Ollama Configuration
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=llama2
```

---

### Option 3: 🐳 Docker Installation (Cross-Platform)

Perfect for containerized deployment or if you don't want to install Ollama directly on your system!

#### Prerequisites

- **Docker Desktop** (Mac/Windows) or **Docker Engine** (Linux)
- **Docker Compose** (usually included with Docker Desktop)

#### Quick Start

```bash
# Clone the repository
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain

# Start all services (Ollama + Chatbot)
docker-compose up --build
```

This will:
- 🚀 Start the Ollama server in a container
- 🤖 Pull the llama2 model automatically
- 📱 Build and start the chatbot application
- 🌐 Make the chatbot available at `http://localhost:8501`

#### Docker Commands

```bash
# Start services (detached mode)
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Stop and remove volumes (clean slate)
docker-compose down -v

# Rebuild containers
docker-compose up --build
```

#### Docker Architecture

The `docker-compose.yml` sets up:
- **ollama** service: Runs Ollama server (port 11434)
- **chatbot** service: Runs the Streamlit application (port 8501)
- **ollama-init** service: One-time service to pull the llama2 model
- **Persistent storage**: Ollama models are stored in a Docker volume

#### GPU Support in Docker (Optional)

For better performance with GPU acceleration, uncomment the GPU section in `docker-compose.yml`:

```yaml
deploy:
  resources:
    reservations:
      devices:
        - driver: nvidia
          count: 1
          capabilities: [gpu]
```

**Requirements**: NVIDIA GPU + nvidia-docker installed

## 💡 Usage

### Running the Chatbot

#### If you used Automated/Manual Setup:

1. **Activate virtual environment** (if not already active):

**macOS/Linux:**
```bash
source venv/bin/activate
```

**Windows:**
```bash
venv\Scripts\activate
```

2. **Make sure Ollama is running** on your system

3. **Start the chatbot**:
```bash
cd chatbot
streamlit run localama.py
```

4. **Open your browser** to `http://localhost:8501`

5. **Start chatting!** Type your questions and get responses from Llama2

#### If you used Docker:

1. **Start the services** (if not running):
```bash
docker-compose up -d
```

2. **Open your browser** to `http://localhost:8501`

3. **Start chatting!** Everything runs in containers

4. **Stop when done**:
```bash
docker-compose down
```

### How It Works

The chatbot uses:
- **LangChain** for orchestrating the conversation flow
- **Ollama** as the LLM provider (running Llama2 locally)
- **Streamlit** for the web interface
- **ChatPromptTemplate** for structured prompts with system and user messages
- **StrOutputParser** for clean text output

## 🛠️ Technologies Used

### Core Components
- **LangChain Core**: Framework for building LLM applications
- **LangChain Community**: Community integrations including Ollama
- **Ollama**: Local LLM runtime (Llama2)
- **Streamlit**: Interactive web application framework
- **python-dotenv**: Environment variable management

### Architecture

```
User Input → Streamlit UI → ChatPromptTemplate → Ollama (Llama2) → StrOutputParser → Display Output
```

## 🔧 Configuration

### Environment Variables

The setup scripts automatically create a `.env` file. You can customize it:

```env
# LangSmith Configuration (Optional - for tracing and monitoring)
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key_here

# Ollama Configuration
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=llama2
```

For Docker, these are set in `docker-compose.yml` and can be overridden with a `.env` file.

### Customizing the Model

To use a different Ollama model, modify `localama.py`:

```python
llm = Ollama(model="llama2")  # Change to "mistral", "codellama", etc.
```

Available Ollama models:
- `llama2` - General purpose conversational model
- `mistral` - Fast and capable model
- `codellama` - Specialized for code
- `neural-chat` - Optimized for chat
- And many more at [Ollama Library](https://ollama.ai/library)

### Customizing the Prompt

Edit the prompt template in `localama.py`:

```python
prompt = ChatPromptTemplate.from_messages([
    ("system", "You are a helpful assistant. Please response to the user queries"),
    ("user", "Question:{question}")
])
```

## 📊 Use Cases

1. **Private Assistant**: Ask questions without sending data to external APIs
2. **Offline Chatbot**: Works without internet connection
3. **Learning Tool**: Experiment with LangChain and local LLMs
4. **Development**: Test and prototype LLM applications locally
5. **Research**: Study LLM behavior in a controlled environment

## 🚀 Advanced Usage

### Adding Memory

To add conversation memory, install additional dependencies:

```bash
pip install langchain
```

Then modify the code to include conversation history:

```python
from langchain.memory import ConversationBufferMemory
from langchain.chains import ConversationChain

memory = ConversationBufferMemory()
conversation = ConversationChain(llm=llm, memory=memory)
```

### Different Model Sizes

Ollama supports various model sizes. Larger models provide better responses but require more resources:

- `llama2:7b` - Smallest, fastest (default)
- `llama2:13b` - Balanced performance
- `llama2:70b` - Highest quality (requires significant RAM)

## 🔍 Troubleshooting

### Ollama Connection Issues (Local Installation)

If you get connection errors:
1. Verify Ollama is running: `ollama list`
2. Check if the model is installed: `ollama list`
3. Try pulling the model again: `ollama pull llama2`
4. Restart Ollama service

### Docker Issues

**Container won't start:**
```bash
# Check container logs
docker-compose logs chatbot
docker-compose logs ollama

# Restart services
docker-compose restart
```

**Model not downloading:**
```bash
# Check ollama-init logs
docker-compose logs ollama-init

# Manually pull model
docker-compose exec ollama ollama pull llama2
```

**Port already in use:**
```bash
# Stop conflicting services
docker ps  # See what's using ports

# Or change ports in docker-compose.yml
# Change "8501:8501" to "8502:8501" for chatbot
```

**Out of disk space:**
```bash
# Clean up Docker resources
docker system prune -a
docker volume prune
```

### Setup Script Issues

**Permission denied (Mac/Linux):**
```bash
chmod +x setup.sh
./setup.sh
```

**Script fails on Windows:**
- Run Command Prompt or PowerShell as Administrator
- Ensure Python is in PATH

### Slow Responses

- Ensure you have adequate RAM (8GB+ recommended)
- Try a smaller model variant
- Close other resource-intensive applications
- Consider using GPU acceleration (Docker GPU support)

### Port Already in Use (Local)

If Streamlit's default port (8501) is busy:
```bash
streamlit run localama.py --server.port 8502
```

### Virtual Environment Issues

**Can't activate venv:**
```bash
# Delete and recreate
rm -rf venv
python3 -m venv venv  # Mac/Linux
python -m venv venv   # Windows
```

### Import Errors

```bash
# Ensure you're in virtual environment
which python  # Should show path to venv

# Reinstall dependencies
pip install -r requirements.txt --force-reinstall
```

## 📝 Dependencies

### Python Dependencies

The project uses minimal Python dependencies:

```
langchain_core       # Core LangChain functionality
langchain_community  # Ollama integration
python-dotenv       # Environment variable management
streamlit           # Web UI framework
```

### System Dependencies

- **Ollama** (if running locally): LLM runtime environment
- **Docker & Docker Compose** (if using Docker): Container platform

### Installation Method Comparison

| Feature | Automated Setup | Manual Setup | Docker |
|---------|----------------|--------------|--------|
| **Ease of Setup** | ⭐⭐⭐⭐⭐ Very Easy | ⭐⭐⭐ Moderate | ⭐⭐⭐⭐ Easy |
| **Ollama Required** | ✅ Yes | ✅ Yes | ❌ No (containerized) |
| **System Dependencies** | Medium | Medium | Low (just Docker) |
| **Isolation** | Virtual env | Virtual env | Full container |
| **Best For** | Quick start | Control freaks | Production/Clean |
| **Cross-Platform** | ✅ Yes | ✅ Yes | ✅ Yes |
| **GPU Support** | ✅ Native | ✅ Native | ⚠️ Requires nvidia-docker |

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

## 📄 License

This project is licensed under the terms included in the LICENSE file.

## 🙏 Acknowledgments

- **LangChain Team** for the excellent framework
- **Ollama Team** for making local LLMs accessible
- **Meta AI** for the Llama2 model
- **Streamlit Team** for the intuitive UI framework

## 📚 Additional Resources

- [LangChain Documentation](https://python.langchain.com/)
- [Ollama Documentation](https://ollama.ai/)
- [Streamlit Documentation](https://docs.streamlit.io/)
- [Llama2 Model Card](https://ai.meta.com/llama/)

## 📧 Support

For questions or issues:
1. Check the troubleshooting section
2. Review Ollama's documentation
3. Open an issue in the repository

---

## 📋 Summary

### What You Get

✅ **Privacy-focused** local chatbot powered by Llama2  
✅ **Three installation methods**: Automated, Manual, and Docker  
✅ **Cross-platform** support for Mac, Windows, and Linux  
✅ **Production-ready** with Docker and container orchestration  
✅ **Extensible** architecture built on LangChain  
✅ **Well-documented** with troubleshooting guides  

### Perfect For

- 🔒 Privacy-conscious users who want local AI
- 💻 Developers learning LangChain and LLMs
- 🏢 Organizations with data privacy requirements
- 🧪 Researchers experimenting with prompt engineering
- 🚀 Anyone wanting an offline AI assistant

### System Requirements

**Minimum:**
- 8GB RAM
- 10GB free disk space
- Python 3.8+ (or Docker)
- Internet (for initial setup only)

**Recommended:**
- 16GB+ RAM
- 20GB+ free disk space
- SSD for better performance
- GPU (optional, for faster inference)

---

## 🎯 Next Steps

After setup, try:
1. 💬 Ask the chatbot questions about any topic
2. 🔧 Customize prompts in `chatbot/localama.py`
3. 🤖 Switch to different Ollama models (mistral, codellama, etc.)
4. 📊 Enable LangSmith tracing to monitor conversations
5. 🧠 Add conversation memory for context-aware responses
6. 🌐 Deploy with Docker for production use

---

**Note**: This chatbot runs entirely on your local machine. No data is sent to external servers (except for optional LangSmith tracing if enabled).

**Star ⭐ this repo if you find it helpful!**
