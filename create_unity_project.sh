#!/bin/bash

# Script om een nieuw Unity project te maken met MCP for Unity package

PROJECT_NAME="MyUnityMCPProject"
PROJECT_PATH="./$PROJECT_NAME"

echo "🚀 Unity MCP Project Creator"
echo "=============================="
echo ""

# Check of Unity Hub of Unity Editor beschikbaar is
if command -v Unity &> /dev/null; then
    UNITY_PATH=$(which Unity)
    echo "✓ Unity Editor gevonden: $UNITY_PATH"
elif [ -d "/Applications/Unity/Hub/Editor" ]; then
    # Zoek de nieuwste Unity versie
    LATEST_UNITY=$(ls -t /Applications/Unity/Hub/Editor | head -1)
    UNITY_PATH="/Applications/Unity/Hub/Editor/$LATEST_UNITY/Unity.app/Contents/MacOS/Unity"
    if [ -f "$UNITY_PATH" ]; then
        echo "✓ Unity Editor gevonden: $UNITY_PATH"
    else
        echo "❌ Unity Editor niet gevonden. Installeer Unity via Unity Hub."
        exit 1
    fi
else
    echo "❌ Unity Editor niet gevonden. Installeer Unity via Unity Hub."
    echo "   Download: https://unity.com/download"
    exit 1
fi

# Maak project directory
if [ -d "$PROJECT_PATH" ]; then
    echo "⚠️  Project '$PROJECT_NAME' bestaat al!"
    read -p "Wil je het overschrijven? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Geannuleerd."
        exit 0
    fi
    rm -rf "$PROJECT_PATH"
fi

echo ""
echo "📦 Project aanmaken: $PROJECT_PATH"
mkdir -p "$PROJECT_PATH"

# Maak basis Unity project structuur
mkdir -p "$PROJECT_PATH/Assets"
mkdir -p "$PROJECT_PATH/ProjectSettings"
mkdir -p "$PROJECT_PATH/Packages"

# Maak een minimale ProjectVersion.txt
cat > "$PROJECT_PATH/ProjectSettings/ProjectVersion.txt" << EOF
m_EditorVersion: 2021.3.45f2
m_EditorVersionWithRevision: 2021.3.45f2 (88f88f591b2e)
EOF

# Maak manifest.json met MCP package
cat > "$PROJECT_PATH/Packages/manifest.json" << EOF
{
  "dependencies": {
    "com.unity.testtools.codecoverage": "1.2.2",
    "com.coplay.mcp-for-unity": "file:../MCPForUnity"
  },
  "scopedRegistries": []
}
EOF

echo "✓ Basis project structuur aangemaakt"
echo ""
echo "📝 Volgende stappen:"
echo "   1. Open Unity Hub"
echo "   2. Klik op 'Add' of 'Open'"
echo "   3. Selecteer de map: $(pwd)/$PROJECT_NAME"
echo "   4. Unity zal automatisch de ontbrekende ProjectSettings genereren"
echo ""
echo "   OF gebruik dit commando om Unity direct te openen:"
echo "   $UNITY_PATH -projectPath \"$(pwd)/$PROJECT_NAME\""
echo ""
echo "✨ Na het openen in Unity:"
echo "   - Ga naar Window > MCP for Unity"
echo "   - Klik op 'Auto-Setup'"
echo "   - Start de Bridge"
echo ""

