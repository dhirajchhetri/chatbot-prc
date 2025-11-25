@echo off
setlocal enabledelayedexpansion

:: Script banner
echo ============================================================
echo     LangChain Ollama Chatbot Setup Script (Windows)
echo ============================================================
echo.

:: Detect Operating System
echo [1/7] Detecting Operating System...
echo [+] Detected: Windows
echo.

:: Check Python installation
echo [2/7] Checking Python installation...
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [-] Python is not installed.
    echo Please install Python 3.8 or higher from https://www.python.org/
    pause
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo [+] Python is installed: %PYTHON_VERSION%
echo.

:: Check if Ollama is installed
echo [3/7] Checking Ollama installation...
where ollama >nul 2>&1
if %errorlevel% neq 0 (
    echo [-] Ollama is not installed.
    echo.
    echo To install Ollama on Windows:
    echo   Download from: https://ollama.ai/download
    echo.
    set /p CONTINUE="Do you want to continue without Ollama? (Docker setup will still work) [y/N]: "
    if /i not "!CONTINUE!"=="y" (
        exit /b 1
    )
) else (
    echo [+] Ollama is installed
    
    :: Check if tinyllama model is available
    echo    Checking for tinyllama model...
    ollama list | findstr /i "tinyllama" >nul 2>&1
    if %errorlevel% neq 0 (
        echo    [!] tinyllama model not found. Pulling model...
        ollama pull tinyllama
        if !errorlevel! equ 0 (
            echo    [+] tinyllama model installed successfully
        ) else (
            echo    [-] Failed to pull tinyllama model
        )
    ) else (
        echo    [+] tinyllama model is already installed
    )
)
echo.

:: Create virtual environment
echo [4/7] Creating virtual environment...
if exist "venv" (
    echo [!] Virtual environment already exists. Removing old environment...
    rmdir /s /q venv
)

python -m venv venv
if %errorlevel% neq 0 (
    echo [-] Failed to create virtual environment
    pause
    exit /b 1
)
echo [+] Virtual environment created successfully
echo.

:: Activate virtual environment
echo [5/7] Activating virtual environment...
call venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [-] Failed to activate virtual environment
    pause
    exit /b 1
)
echo [+] Virtual environment activated
echo.

:: Upgrade pip
echo [6/7] Upgrading pip...
python -m pip install --upgrade pip
if %errorlevel% neq 0 (
    echo [!] Failed to upgrade pip, continuing...
)
echo [+] pip upgraded successfully
echo.

:: Install requirements
echo [7/7] Installing required packages...
if not exist "requirements.txt" (
    echo [-] requirements.txt not found
    pause
    exit /b 1
)

pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [-] Failed to install some packages
    pause
    exit /b 1
)
echo [+] All packages installed successfully
echo.

:: Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    (
        echo # LangSmith Configuration (Optional - for tracing and monitoring^)
        echo LANGCHAIN_TRACING_V2=true
        echo LANGCHAIN_API_KEY=your_langchain_api_key_here
        echo.
        echo # Ollama Configuration (Default values^)
        echo OLLAMA_BASE_URL=http://localhost:11434
        echo OLLAMA_MODEL=tinyllama
    ) > .env
    echo [+] .env file created. Please update with your API keys if needed.
    echo.
)

:: Final instructions
echo ============================================================
echo            Setup completed successfully! 🎉
echo ============================================================
echo.
echo To run the chatbot:
echo   1. Activate virtual environment: venv\Scripts\activate
echo   2. Navigate to chatbot folder:   cd chatbot
echo   3. Run the application:          streamlit run localama.py
echo.
echo To use Docker instead:
echo   1. Build and run:                docker-compose up --build
echo   2. Access at:                    http://localhost:8501
echo.
echo To deactivate virtual environment:
echo   deactivate
echo.
pause

