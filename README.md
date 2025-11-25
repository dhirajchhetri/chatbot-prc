# Updated-Langchain

A comprehensive LangChain implementation repository showcasing various use cases including chatbots, RAG (Retrieval-Augmented Generation) systems, API servers, and agent implementations using multiple LLM providers.

## 🌟 Features

- **Multiple LLM Integrations**: OpenAI GPT, Groq (Mixtral & Llama3), Ollama (Llama2), and HuggingFace models
- **RAG Implementations**: Document-based Q&A systems with PDF processing
- **Vector Store Support**: FAISS, ChromaDB, and ObjectBox implementations
- **API Server**: FastAPI with LangServe for serving LLM endpoints
- **Interactive UIs**: Streamlit-based chatbots and demo applications
- **Agent Systems**: LangChain agents for complex task execution
- **Document Processing**: PDF loading and text splitting capabilities`
- **LangSmith Integration**: Built-in tracing and monitoring support

## 📁 Project Structure

```
Updated-Langchain/
├── agents/                    # LangChain agents implementations
│   └── agents.ipynb
├── api/                       # FastAPI server with LangServe
│   ├── app.py                # API server with OpenAI and Ollama endpoints
│   └── client.py             # Streamlit client for API consumption
├── chain/                     # LangChain chain implementations
│   ├── attention.pdf
│   └── retriever.ipynb       # Document retrieval chains
├── chatbot/                   # Chatbot implementations
│   ├── app.py                # OpenAI chatbot with Streamlit
│   └── localama.py           # Local Llama2 chatbot
├── groq/                      # Groq API implementations
│   ├── app.py                # RAG with Groq and web scraping
│   ├── groq.ipynb
│   └── llama3.py             # Llama3 with PDF-based RAG
├── huggingface/               # HuggingFace integrations
│   ├── huggingface.ipynb
│   └── us_census/            # Sample PDF documents
├── objectbox/                 # ObjectBox vector store implementation
│   ├── app.py                # RAG with ObjectBox and Llama3
│   └── us_census/            # Sample PDF documents
├── openai/                    # OpenAI specific implementations
│   └── GPT4o_Lanchain_RAG.ipynb
├── rag/                       # RAG implementations and examples
│   ├── attention.pdf
│   ├── simplerag.ipynb
│   └── speech.txt
├── requirements.txt           # Project dependencies
└── README.md
```

## 🚀 Getting Started

### Prerequisites

- Python 3.8 or higher
- API Keys for:
  - OpenAI (optional)
  - Groq (optional)
  - LangChain (for LangSmith tracing, optional)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/Updated-Langchain.git
cd Updated-Langchain
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Create a `.env` file in the root directory with your API keys:
```env
OPENAI_API_KEY=your_openai_api_key_here
GROQ_API_KEY=your_groq_api_key_here
LANGCHAIN_API_KEY=your_langchain_api_key_here
```

## 💡 Usage Examples

### 1. Running the API Server

Start the FastAPI server with LangServe endpoints:

```bash
cd api
python app.py
```

The server will start on `http://localhost:8000` with the following endpoints:
- `/openai` - Direct OpenAI chat endpoint
- `/essay` - Essay generation using OpenAI
- `/poem` - Poem generation using Ollama Llama2

### 2. OpenAI Chatbot

Run the OpenAI-powered chatbot with Streamlit:

```bash
cd chatbot
streamlit run app.py
```

### 3. Local Llama2 Chatbot

Run the local Ollama Llama2 chatbot:

```bash
cd chatbot
streamlit run localama.py
```

**Note**: Requires Ollama to be installed locally with the Llama2 model.

### 4. Groq RAG with Web Scraping

RAG implementation using Groq's Mixtral model with web document loading:

```bash
cd groq
streamlit run app.py
```

### 5. Groq RAG with PDF Documents

RAG implementation using Groq's Llama3 with PDF document processing:

```bash
cd groq
streamlit run llama3.py
```

### 6. ObjectBox Vector Store RAG

RAG implementation using ObjectBox as the vector store:

```bash
cd objectbox
streamlit run app.py
```

### 7. API Client

Run the Streamlit client to interact with the API server:

```bash
cd api
streamlit run client.py
```

## 🛠️ Technologies Used

### Core Frameworks
- **LangChain**: Framework for building LLM applications
- **LangServe**: For deploying LangChain runnables as REST APIs
- **FastAPI**: Modern web framework for building APIs
- **Streamlit**: For building interactive web applications

### LLM Providers
- **OpenAI**: GPT-3.5-turbo, GPT-4
- **Groq**: Mixtral-8x7b-32768, Llama3-8b-8192
- **Ollama**: Llama2 (local)
- **HuggingFace**: Various models

### Vector Stores
- **FAISS**: Facebook AI Similarity Search
- **ChromaDB**: Open-source embedding database
- **ObjectBox**: High-performance vector database

### Additional Libraries
- **PyPDF2/pypdf**: PDF processing
- **BeautifulSoup4**: Web scraping
- **Sentence Transformers**: Text embeddings
- **python-dotenv**: Environment variable management

## 📝 Features by Module

### API Module
- FastAPI server with multiple LLM endpoints
- OpenAI and Ollama integration
- Custom prompt templates for essays and poems
- LangServe integration for easy deployment

### Chatbot Module
- OpenAI GPT-3.5-turbo chatbot
- Local Llama2 chatbot using Ollama
- Streamlit UI for easy interaction
- LangSmith tracing support

### Groq Module
- Web-based document loading and RAG
- PDF-based document Q&A
- FAISS vector store integration
- Document similarity search
- Response time tracking

### ObjectBox Module
- PDF directory loading
- ObjectBox vector store implementation
- Document embedding and retrieval
- Groq Llama3 integration

### RAG Module
- Simple RAG implementations
- Document processing examples
- Multiple document formats support

### Agents Module
- LangChain agents for complex tasks
- Tool integration
- Sequential and parallel execution

## 🔧 Configuration

### Environment Variables

Create a `.env` file with the following variables:

```env
# OpenAI Configuration
OPENAI_API_KEY=your_openai_api_key

# Groq Configuration
GROQ_API_KEY=your_groq_api_key

# LangSmith Configuration (optional, for tracing)
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key
```

### Model Configuration

You can customize the models used in each implementation:

- **OpenAI**: Modify `model="gpt-3.5-turbo"` to use different GPT models
- **Groq**: Change `model_name="mixtral-8x7b-32768"` or `model_name="Llama3-8b-8192"`
- **Ollama**: Update `model="llama2"` to use different local models

### Vector Store Configuration

Adjust chunk sizes and overlap for document processing:

```python
RecursiveCharacterTextSplitter(
    chunk_size=1000,      # Size of each text chunk
    chunk_overlap=200     # Overlap between chunks
)
```

## 📊 Use Cases

1. **Document Q&A Systems**: Build intelligent systems that answer questions based on your documents
2. **API Services**: Deploy LLM capabilities as REST APIs
3. **Chatbots**: Create conversational AI applications
4. **Research & Experimentation**: Test different LLM providers and configurations
5. **RAG Applications**: Implement retrieval-augmented generation for accurate responses
6. **Agent Systems**: Build autonomous agents for complex workflows

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the terms included in the LICENSE file.

## 🙏 Acknowledgments

- LangChain team for the amazing framework
- OpenAI, Groq, and HuggingFace for LLM APIs
- Streamlit team for the interactive UI framework
- The open-source community

## 📧 Contact

For questions or suggestions, please open an issue in the repository.

---

**Note**: Make sure to install Ollama separately if you want to use local models. Visit [Ollama's website](https://ollama.ai/) for installation instructions.
