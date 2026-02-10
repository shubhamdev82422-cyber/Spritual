#!/bin/bash

# Flutter Project Setup Script
# This script runs all necessary commands to set up the Flutter project

set -e  # Exit on error

echo "🚀 Starting Flutter Project Setup..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Clean Flutter project
echo -e "${BLUE}Step 1: Cleaning Flutter project...${NC}"
flutter clean
echo -e "${GREEN}✓ Clean completed${NC}"
echo ""

# Step 2: Get Flutter dependencies
echo -e "${BLUE}Step 2: Getting Flutter dependencies...${NC}"
flutter pub get
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Step 3: Generate localization files
echo -e "${BLUE}Step 3: Generating localization files...${NC}"
flutter gen-l10n
echo -e "${GREEN}✓ Localization files generated${NC}"
echo ""

# Step 4: Run build_runner (if needed for code generation)
echo -e "${BLUE}Step 4: Running build_runner for code generation...${NC}"
flutter pub run build_runner build --delete-conflicting-outputs
echo -e "${GREEN}✓ Code generation completed${NC}"
echo ""

# Step 5: Analyze code
echo -e "${BLUE}Step 5: Analyzing code...${NC}"
flutter analyze
echo -e "${GREEN}✓ Code analysis completed${NC}"
echo ""

echo -e "${GREEN}✅ Setup completed successfully!${NC}"
echo ""
echo "You can now run:"
echo "  flutter run"
echo ""
