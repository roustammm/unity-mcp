# Unity Project Openen

Dit Unity project kan nu worden geopend in Unity Editor.

## Stappen om het project te openen:

### Optie 1: Via Unity Hub (Aanbevolen)
1. Open **Unity Hub**
2. Klik op **"Open"** of **"Add"**
3. Navigeer naar deze map: `TestProjects/UnityMCPTests`
4. Selecteer de map en klik **"Open"**
5. Unity zal automatisch de ontbrekende ProjectSettings bestanden genereren

### Optie 2: Direct vanuit Unity Editor
1. Open Unity Editor
2. Ga naar **File > Open Project**
3. Selecteer de map: `TestProjects/UnityMCPTests`
4. Klik **"Open"**

## Na het openen:

1. Unity zal mogelijk vragen om de project versie te upgraden - dit is normaal
2. Wacht tot Unity klaar is met het importeren van assets
3. Ga naar **Window > MCP for Unity** om de MCP configuratie te openen
4. Klik op **"Auto-Setup"** om de MCP server te configureren
5. Start de **Unity Bridge** om verbinding te maken met je MCP client

## Problemen oplossen:

Als Unity het project niet herkent:
- Zorg dat je Unity 2021.3 LTS of nieuwer hebt geïnstalleerd
- Controleer of de `Assets` en `ProjectSettings` mappen aanwezig zijn
- Probeer het project opnieuw te openen

## MCP Package Installeren:

Het project gebruikt de MCP for Unity package. Deze wordt automatisch geïnstalleerd via de `Packages/manifest.json` configuratie.

Als de package niet automatisch wordt geïnstalleerd:
1. Ga naar **Window > Package Manager**
2. Klik op **"+"** > **"Add package from disk..."**
3. Navigeer naar `../../MCPForUnity/package.json`
4. Klik **"Open"**

