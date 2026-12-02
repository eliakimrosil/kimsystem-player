#!/bin/bash
# ==============================================================================
# KimSystem Player & Audio Subsystem Uninstaller
# ==============================================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${RED}${BOLD}Uninstalling KimSystem Player & Audio Subsystem...${NC}"

# Stop any active media playback
if command -v kimsystem-media-player >/dev/null 2>&1; then
    kimsystem-media-player stop >/dev/null 2>&1 || true
fi

TOOLS=("play-yt" "kimsystem-media-player" "kimsystem-audio" "kimsystem-volume" "kimsystem-tts")
for tool in "${TOOLS[@]}"; do
    rm -f "/usr/local/bin/$tool" "/usr/bin/$tool"
    echo -e "  ${GREEN}✓${NC} Removed $tool"
done

echo ""
echo -e "${GREEN}Uninstallation complete.${NC}"
