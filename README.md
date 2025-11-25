# LangChain Ollama Chatbot

A simple and efficient chatbot implementation using LangChain with Ollama's Llama2 model. This chatbot runs entirely locally, providing privacy and offline capabilities.

## 🌟 Features

- **Local LLM**: Uses Ollama's Llama2 model running on your machine
- **Interactive UI**: Streamlit-based web interface for easy interaction
- **LangChain Integration**: Leverages LangChain for prompt management and output parsing
- **LangSmith Tracing**: Built-in support for monitoring and debugging with LangSmith (optional)
- **Privacy-First**: All processing happens locally on your machine

## 📁 Project Structure

```
Updated-Langchain/
├── chatbot/
│   └── localama.py           # Local Llama2 chatbot with Ollama
├── requirements.txt          # Project dependencies
├── LICENSE
└── README.md
```

## 🚀 Getting Started

### Prerequisites

1. **Python 3.8 or higher**
2. **Ollama**: Install Ollama from [https://ollama.ai/](https://ollama.ai/)
3. **Llama2 Model**: After installing Ollama, pull the Llama2 model:

```bash
ollama pull llama2
```

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain
```

2. Install Python dependencies:
```bash
pip install -r requirements.txt
```

3. (Optional) Create a `.env` file in the root directory for LangSmith tracing:
```env
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key_here
```

## 💡 Usage

### Running the Ollama Chatbot

1. Make sure Ollama is running on your system
2. Ensure the Llama2 model is downloaded (`ollama pull llama2`)
3. Start the chatbot:

```bash
cd chatbot
streamlit run localama.py
```

4. Open your browser to the URL shown (typically `http://localhost:8501`)
5. Type your questions in the text input and get responses from the local Llama2 model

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

### Environment Variables (Optional)

For LangSmith tracing and monitoring:

```env
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key
```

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

### Ollama Connection Issues

If you get connection errors:
1. Verify Ollama is running: `ollama list`
2. Check if the model is installed: `ollama list`
3. Try pulling the model again: `ollama pull llama2`

### Slow Responses

- Ensure you have adequate RAM (8GB+ recommended)
- Try a smaller model variant
- Close other resource-intensive applications

### Port Already in Use

If Streamlit's default port (8501) is busy:
```bash
streamlit run localama.py --server.port 8502
```

## 📝 Dependencies

The project uses minimal dependencies:

```
langchain_core       # Core LangChain functionality
langchain_community  # Ollama integration
python-dotenv       # Environment variable management
streamlit           # Web UI framework
```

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

**Note**: This chatbot runs entirely on your local machine. No data is sent to external servers (except for optional LangSmith tracing if enabled).
