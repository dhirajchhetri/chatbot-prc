from langchain_core.prompts import ChatPromptTemplate
from langchain_core.output_parsers import StrOutputParser
from langchain_community.llms import Ollama
import streamlit as st
import os
from dotenv import load_dotenv

load_dotenv()

# Only enable LangSmith tracing if API key is provided
if os.getenv("LANGCHAIN_API_KEY"):
    os.environ["LANGCHAIN_TRACING_V2"] = "true"
    os.environ["LANGCHAIN_API_KEY"] = os.getenv("LANGCHAIN_API_KEY")
else:
    os.environ["LANGCHAIN_TRACING_V2"] = "false"

# Get Ollama base URL from environment (defaults to localhost for local development)
OLLAMA_BASE_URL = os.getenv("OLLAMA_BASE_URL", "http://localhost:11434")

## Prompt Template

prompt=ChatPromptTemplate.from_messages(
    [
        ("system","You are a helpful assistant. Please response to the user queries"),
        ("user","Question:{question}")
    ]
)
## streamlit framework

st.title('Langchain Chatbot with TinyLlama (Fast & Efficient)')
input_text=st.text_input("Search the topic u want")

# ollama TinyLlama LLm - Fast and efficient for CPU inference
llm=Ollama(model="tinyllama", base_url=OLLAMA_BASE_URL)
output_parser=StrOutputParser()
chain=prompt|llm|output_parser

if input_text:
    st.write(chain.invoke({"question":input_text}))