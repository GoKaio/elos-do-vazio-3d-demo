# Changelog — Elos do Vazio 3D (Demo)

Todas as mudanças relevantes da versão de demonstração pública.  
Repositório base (fonte única de verdade): https://github.com/GoKaio/elos-do-vazio

## `[0.1.0-demo]` — Demo Pública 3D

### Adicionado
- **Abertura & Marca Oficial:** Splash screen sequencial (**Godot Engine 4 → GozyGrid Studios / Casa da Foto Studio → `logo_jogo`**) com fade suave, áudio curto e pulo após o primeiro quadro; `logo_jogo` integrado no ícone da janela, tela de título e menu de pausa.
- **Início Solo & Progressão de Equipe:** Campanha começa com o Cavaleiro **Avel**; **Nara** (Patrulheira) e **Silas** (Necromante) são recrutados progressivamente conforme marcos da história.
- **Vila das Marés & Mundo Aberto Contínuo:** 8 NPCs com `grounding` limpo, streaming por setores (`WorldStreamer`) sem teleporte e bloqueios físicos por missão (`QuestGate3D`).
- **4 Portais de Cripta/Caverna & Mega-Dungeon:** *Cripta dos Ossos*, *Forja Submersa*, *Caldeira do Dragão* e *Cidadela do Vazio* (9 câmaras + elevadores mecânicos internos + puzzles ambientais).
- **Combate Reativo estilo *Expedition 33*:** PA (`0–9`), **QTEs encadeados contínuos por golpe** sem reset de animação, `InputBuffer`, mira em Ponto Fraco (`WeakSpotArea3D`), telegraphs explícitos (**Salto dourado**, **Esquiva**, **Parry em câmera lenta**) e **contra-ataque após aparar 75%+ do combo inimigo**. **Sem limite de tentativas.**
- **Suporte a Controle:** Xbox / PlayStation / XInput com troca dinâmica de ícones, deadzone calibrada e vibração opcional.
- **QA & Empacotamento:** Suíte automatizada (`audit.py`, `audit_rigs.py`, `anti_bypass.tscn`, `demo_smoke.gd`, `validate.py`), script de instalador Inno Setup (`ElosDoVazio_Demo.iss`), pacote `.zip` com SHA-256 e workflow CI `.github/workflows/demo-check.yml`.

### Preservado
- Todos os arquivos Python da raiz (fonte de verdade das regras) e `./roblox_remake` permanecem inalterados.
- Créditos completos de áudio (FlareTeam, Brandon Morris, Justin Nichol, Clint Bellanger, OpenGameArt) e assets 3D/PBR (KayKit, Quaternius, Kenney, Poly Haven).
