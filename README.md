# homebrew-tap

Tap personal de Homebrew de jonathanleivag.

## JLDB

Cliente de bases de datos para macOS con carpetas por entorno y protección de Producción.

```bash
brew install --cask jonathanleivag/tap/jldb
```

## dimg

Construye imágenes Docker sin ir a Docker Hub: detecta los Dockerfiles, arma el tag `rama_hashCorto`, sugiere el
repositorio de tu Docker Hub por nombre y hace build y push opcional con log en vivo. Inicio de sesión desde la app.

```bash
brew install --cask jonathanleivag/tap/dimg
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

