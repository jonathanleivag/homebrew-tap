# homebrew-tap

Tap personal de Homebrew de jonathanleivag.

## JLDB

Cliente de bases de datos para macOS con carpetas por entorno y protección de Producción.

```bash
brew install --cask jonathanleivag/tap/jldb
```

## jldb-cli

JLDB en la terminal: TUI al estilo lazygit/k9s y comandos para scripts, con las mismas conexiones, carpetas,
protección y auditoría que la app. Incluye Touch ID y el servidor MCP para conectar una IA.

```bash
brew install jonathanleivag/tap/jldb-cli
jldb            # interfaz interactiva (? muestra los atajos)
jldb ls         # lista las conexiones
jldb query <conexión> "SELECT 1" -o json
```

