#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script banner
echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║    LangChain Ollama Chatbot Setup Script (Mac/Linux)  ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Detect operating system
echo -e "${YELLOW}[1/7] Detecting Operating System...${NC}"
OS_TYPE=$(uname -s)
if [[ "$OS_TYPE" == "Darwin" ]]; then
    echo -e "${GREEN}✓ Detected: macOS${NC}"
    OS="macOS"
elif [[ "$OS_TYPE" == "Linux" ]]; then
    echo -e "${GREEN}✓ Detected: Linux${NC}"
    OS="Linux"
else
    echo -e "${RED}✗ Unsupported operating system: $OS_TYPE${NC}"
    exit 1
fi
echo ""

# Check Python installation
echo -e "${YELLOW}[2/7] Checking Python installation...${NC}"
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | awk '{print $2}')
    echo -e "${GREEN}✓ Python3 is installed: $PYTHON_VERSION${NC}"
    PYTHON_CMD="python3"
    PIP_CMD="pip3"
else
    echo -e "${RED}✗ Python3 is not installed.${NC}"
    echo -e "${YELLOW}Please install Python 3.8 or higher from https://www.python.org/${NC}"
    exit 1
fi
echo ""

# Check if Ollama is installed
echo -e "${YELLOW}[3/7] Checking Ollama installation...${NC}"
if command -v ollama &> /dev/null; then
    OLLAMA_VERSION=$(ollama --version 2>&1 | head -n 1)
    echo -e "${GREEN}✓ Ollama is installed: $OLLAMA_VERSION${NC}"
    
    # Check if tinyllama model is available
    echo -e "${YELLOW}   Checking for tinyllama model...${NC}"
    if ollama list | grep -q "tinyllama"; then
        echo -e "${GREEN}   ✓ tinyllama model is already installed${NC}"
    else
        echo -e "${YELLOW}   ⚠ tinyllama model not found. Pulling model...${NC}"
        ollama pull tinyllama
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}   ✓ tinyllama model installed successfully${NC}"
        else
            echo -e "${RED}   ✗ Failed to pull tinyllama model${NC}"
        fi
    fi
else
    echo -e "${RED}✗ Ollama is not installed.${NC}"
    echo ""
    if [[ "$OS" == "macOS" ]]; then
        echo -e "${YELLOW}To install Ollama on macOS:${NC}"
        echo "  1. Download from: https://ollama.ai/download"
        echo "  2. Or use Homebrew: brew install ollama"
    else
        echo -e "${YELLOW}To install Ollama on Linux:${NC}"
        echo "  curl -fsSL https://ollama.ai/install.sh | sh"
    fi
    echo ""
    read -p "Do you want to continue without Ollama? (Docker setup will still work) [y/N]: " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi
echo ""

# Create virtual environment
echo -e "${YELLOW}[4/7] Creating virtual environment...${NC}"
if [ -d "venv" ]; then
    echo -e "${YELLOW}⚠ Virtual environment already exists. Removing old environment...${NC}"
    rm -rf venv
fi

$PYTHON_CMD -m venv venv
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Virtual environment created successfully${NC}"
else
    echo -e "${RED}✗ Failed to create virtual environment${NC}"
    exit 1
fi
echo ""

# Activate virtual environment
echo -e "${YELLOW}[5/7] Activating virtual environment...${NC}"
source venv/bin/activate
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Virtual environment activated${NC}"
else
    echo -e "${RED}✗ Failed to activate virtual environment${NC}"
    exit 1
fi
echo ""

# Upgrade pip
echo -e "${YELLOW}[6/7] Upgrading pip...${NC}"
pip install --upgrade pip
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ pip upgraded successfully${NC}"
else
    echo -e "${YELLOW}⚠ Failed to upgrade pip, continuing...${NC}"
fi
echo ""

# Install requirements
echo -e "${YELLOW}[7/7] Installing required packages...${NC}"
if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ All packages installed successfully${NC}"
    else
        echo -e "${RED}✗ Failed to install some packages${NC}"
        exit 1
    fi
else
    echo -e "${RED}✗ requirements.txt not found${NC}"
    exit 1
fi
echo ""

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}Creating .env file...${NC}"
    cat > .env << EOF
# LangSmith Configuration (Optional - for tracing and monitoring)
LANGCHAIN_TRACING_V2=true
LANGCHAIN_API_KEY=your_langchain_api_key_here

# Ollama Configuration (Default values)
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=tinyllama
EOF
    echo -e "${GREEN}✓ .env file created. Please update with your API keys if needed.${NC}"
    echo ""
fi

# Final instructions
echo -e "${GREEN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║           Setup completed successfully! 🎉             ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}To run the chatbot:${NC}"
echo -e "  1. Activate virtual environment: ${YELLOW}source venv/bin/activate${NC}"
echo -e "  2. Navigate to chatbot folder:  ${YELLOW}cd chatbot${NC}"
echo -e "  3. Run the application:          ${YELLOW}streamlit run localama.py${NC}"
echo ""
echo -e "${BLUE}To use Docker instead:${NC}"
echo -e "  1. Build and run:                ${YELLOW}docker-compose up --build${NC}"
echo -e "  2. Access at:                    ${YELLOW}http://localhost:8501${NC}"
echo ""
echo -e "${BLUE}To deactivate virtual environment:${NC}"
echo -e "  ${YELLOW}deactivate${NC}"
echo ""

