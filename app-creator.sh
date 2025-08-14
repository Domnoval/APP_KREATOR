#!/bin/bash

# AI App Creator - Interactive Setup Script
# Run this script to start building a new AI-powered mobile app

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# ASCII Art Banner
echo -e "${PURPLE}"
cat << "EOF"
    ___    ____   ___                 ______                __            
   /   |  /  _/  /   |  ____  ____  / ____/_______  ____ _/ /_____  _____
  / /| |  / /   / /| | / __ \/ __ \/ /   / ___/ _ \/ __ `/ __/ __ \/ ___/
 / ___ |_/ /   / ___ |/ /_/ / /_/ / /___/ /  /  __/ /_/ / /_/ /_/ / /    
/_/  |_/___/  /_/  |_/ .___/ .___/\____/_/   \___/\__,_/\__/\____/_/     
                    /_/   /_/                                            
EOF
echo -e "${NC}"

echo -e "${GREEN}🚀 Welcome to AI App Creator!${NC}"
echo -e "${BLUE}Let's build something amazing together!${NC}"
echo "============================================="
echo ""

# Check prerequisites
echo -e "${YELLOW}📋 Checking prerequisites...${NC}"

command -v node >/dev/null 2>&1 || { echo -e "${RED}❌ Node.js is required but not installed. Please install Node.js first.${NC}"; exit 1; }
command -v npm >/dev/null 2>&1 || { echo -e "${RED}❌ npm is required but not installed.${NC}"; exit 1; }

echo -e "${GREEN}✅ Prerequisites check passed!${NC}"
echo ""

# Gather basic app information
echo -e "${BLUE}📱 Let's gather some basic information about your app:${NC}"
echo ""

read -p "App name (e.g., 'PhotoAI', 'ChatBot Pro'): " APP_NAME
if [ -z "$APP_NAME" ]; then
    echo -e "${RED}App name cannot be empty!${NC}"
    exit 1
fi

# Sanitize app name for folder creation
FOLDER_NAME=$(echo "$APP_NAME" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-\|-$//g')

echo ""
read -p "Core functionality (describe in one sentence): " CORE_FUNCTION
if [ -z "$CORE_FUNCTION" ]; then
    CORE_FUNCTION="AI-powered mobile application"
fi

echo ""
echo "Target platform options:"
echo "1. iOS only"
echo "2. Android only" 
echo "3. Both iOS and Android (recommended)"
read -p "Choose platform (1-3) [3]: " PLATFORM_CHOICE
case $PLATFORM_CHOICE in
    1) PLATFORM="iOS" ;;
    2) PLATFORM="Android" ;;
    *) PLATFORM="Both" ;;
esac

echo ""
echo "AI API options:"
echo "1. OpenAI (GPT-4, DALL-E) - Best for text and image generation"
echo "2. Anthropic (Claude) - Excellent for conversational AI"
echo "3. FAL - Specialized for image/video AI models"
echo "4. Replicate - Wide variety of open-source AI models"
echo "5. Google Gemini - Multimodal AI capabilities"
echo "6. Custom/Multiple APIs"
read -p "Choose AI API (1-6) [1]: " API_CHOICE
case $API_CHOICE in
    1) 
        API_NAME="OpenAI"
        API_DOCS_URL="https://platform.openai.com/docs"
        API_KEY_NAME="OPENAI_API_KEY"
        ;;
    2) 
        API_NAME="Anthropic"
        API_DOCS_URL="https://docs.anthropic.com/"
        API_KEY_NAME="ANTHROPIC_API_KEY"
        ;;
    3) 
        API_NAME="FAL"
        API_DOCS_URL="https://fal.ai/docs"
        API_KEY_NAME="FAL_KEY"
        ;;
    4) 
        API_NAME="Replicate"
        API_DOCS_URL="https://replicate.com/docs"
        API_KEY_NAME="REPLICATE_API_TOKEN"
        ;;
    5) 
        API_NAME="Google Gemini"
        API_DOCS_URL="https://ai.google.dev/docs"
        API_KEY_NAME="GOOGLE_API_KEY"
        ;;
    *) 
        API_NAME="Custom"
        API_DOCS_URL="Multiple APIs"
        API_KEY_NAME="CUSTOM_API_KEYS"
        ;;
esac

echo ""
echo "App category (helps with App Store optimization):"
echo "1. Photo & Video"
echo "2. Productivity" 
echo "3. Entertainment"
echo "4. Education"
echo "5. Business"
echo "6. Utilities"
echo "7. Social Networking"
echo "8. Other"
read -p "Choose category (1-8) [1]: " CATEGORY_CHOICE
case $CATEGORY_CHOICE in
    1) CATEGORY="Photo & Video" ;;
    2) CATEGORY="Productivity" ;;
    3) CATEGORY="Entertainment" ;;
    4) CATEGORY="Education" ;;
    5) CATEGORY="Business" ;;
    6) CATEGORY="Utilities" ;;
    7) CATEGORY="Social Networking" ;;
    *) CATEGORY="Other" ;;
esac

echo ""
echo "Monetization strategy:"
echo "1. Free (no monetization)"
echo "2. Freemium (free with premium features)"
echo "3. Subscription"
echo "4. One-time purchase"
echo "5. Ad-supported"
read -p "Choose monetization (1-5) [1]: " MONETIZATION_CHOICE
case $MONETIZATION_CHOICE in
    1) MONETIZATION="Free" ;;
    2) MONETIZATION="Freemium" ;;
    3) MONETIZATION="Subscription" ;;
    4) MONETIZATION="One-time purchase" ;;
    5) MONETIZATION="Ad-supported" ;;
    *) MONETIZATION="Free" ;;
esac

echo ""
echo -e "${GREEN}📊 App Summary:${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "App Name: ${YELLOW}$APP_NAME${NC}"
echo -e "Functionality: ${YELLOW}$CORE_FUNCTION${NC}"
echo -e "Platform: ${YELLOW}$PLATFORM${NC}"
echo -e "AI API: ${YELLOW}$API_NAME${NC}"
echo -e "Category: ${YELLOW}$CATEGORY${NC}"
echo -e "Monetization: ${YELLOW}$MONETIZATION${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

read -p "Does this look correct? (y/n) [y]: " CONFIRM
if [[ $CONFIRM =~ ^[Nn]$ ]]; then
    echo -e "${YELLOW}Please run the script again to start over.${NC}"
    exit 0
fi

# Create project directory
echo ""
echo -e "${BLUE}📁 Creating project structure...${NC}"

if [ -d "$FOLDER_NAME" ]; then
    echo -e "${YELLOW}⚠️  Directory '$FOLDER_NAME' already exists!${NC}"
    read -p "Do you want to continue and potentially overwrite files? (y/n): " OVERWRITE
    if [[ $OVERWRITE =~ ^[Nn]$ ]]; then
        echo -e "${YELLOW}Exiting...${NC}"
        exit 0
    fi
fi

mkdir -p "$FOLDER_NAME"
cd "$FOLDER_NAME"

# Create directory structure
mkdir -p {src,assets,docs,config,scripts}
mkdir -p assets/{images,icons,screenshots}
mkdir -p docs/{prompts,api-docs,planning}
mkdir -p config/{templates,environments}

echo -e "${GREEN}✅ Project structure created!${NC}"

# Generate current timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo -e "${BLUE}📝 Generating configuration files...${NC}"
echo "Project creation completed at: $TIMESTAMP"