# settings-anti

Configurações do meu Antigravity (VS Code).

## Como Instalar

### Linux / macOS

1. Clone este repositório:
   ```bash
   git clone https://github.com/eudanielhenrique/settings-anti.git
   cd settings-anti
   ```

2. Execute o script de instalação:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. Reinicie o VS Code/Antigravity.

### Windows

1. Copie o conteúdo de `settings.json`, `keybindings.json` e a pasta `snippets` para `%APPDATA%\Code\User\`.
2. Instale as extensões listadas em `extensions.txt`:
   ```powershell
   cat extensions.txt | % { code --install-extension $_ }
   ```
