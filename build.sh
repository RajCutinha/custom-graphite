#!/bin/sh
# Packs the theme into a .vsix without needing vsce.
set -e
cd "$(dirname "$0")"
VERSION=$(python3 -c 'import json;print(json.load(open("package.json"))["version"])')
OUT="herdr-graphite-$VERSION.vsix"
TMP=$(mktemp -d)
mkdir -p "$TMP/extension/themes"
cp package.json README.md "$TMP/extension/"
cp themes/*.json "$TMP/extension/themes/"
cat > "$TMP/extension.vsixmanifest" <<XML
<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
  <Metadata>
    <Identity Language="en-US" Id="herdr-graphite" Version="$VERSION" Publisher="local"/>
    <DisplayName>Herdr Graphite</DisplayName>
    <Description xml:space="preserve">The dark Graphite theme from Herdr Desktop, for VS Code.</Description>
    <Categories>Themes</Categories>
    <Properties>
      <Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.70.0"/>
    </Properties>
  </Metadata>
  <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
  <Dependencies/>
  <Assets>
    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/>
  </Assets>
</PackageManifest>
XML
cat > "$TMP/[Content_Types].xml" <<XML
<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension=".json" ContentType="application/json"/>
  <Default Extension=".md" ContentType="text/markdown"/>
  <Default Extension=".vsixmanifest" ContentType="text/xml"/>
</Types>
XML
rm -f "$OUT"
(cd "$TMP" && zip -qr "$OLDPWD/$OUT" "[Content_Types].xml" extension.vsixmanifest extension)
rm -rf "$TMP"
echo "$OUT"
