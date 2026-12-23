<p align="center">
  <img src="assets/brand/logo_jogo.png" alt="Elos do Vazio 3D" width="540" />
</p>

<p align="center">
  <strong>Versão DEMO Pública 3D · Feito em Godot 4</strong><br />
  <img src="assets/brand/logo_studio.png" alt="GozyGrid Studios" width="160" /><br />
  <em>GoKaio · GozyGrid Studios · Casa da Foto Studio</em>
</p>

---

> ### ⚠️ Aviso — Versão DEMO
> Este repositório distribui a **versão de demonstração jogável** de **Elos do Vazio 3D**.  
> **Repositório base (fonte única de verdade das regras):** https://github.com/GoKaio/elos-do-vazio

---

## 🎬 Trailer Oficial da Demo

https://github.com/user-attachments/assets/c8dfff46-237c-4bb2-ba45-c4be044df6d1

- **Versão HD 720p (download direto):** `ElosDoVazio_3D_Demo_Trailer.mp4` (1280×720 @ 30 fps, H.264/AAC, 33.4 MB) na [**Release v0.1.0-demo**](https://github.com/GoKaio/elos-do-vazio-3d-demo/releases/tag/v0.1.0-demo).
- **Roteiro & guia de exportação (GitHub + Instagram Reels/Stories):** [`docs/trailer_storyboard.md`](docs/trailer_storyboard.md).

---

## 💾 Como Baixar e Instalar a Demo (Windows)

1. Acesse a aba [**Releases**](https://github.com/GoKaio/elos-do-vazio-3d-demo/releases/latest).
2. Baixe:
   - `ElosDoVazio_3D_Demo_Windows.zip`
   - `ElosDoVazio_3D_Demo_Windows.zip.sha256`
3. *(Opcional — recomendado)* Verifique a integridade no PowerShell:
   ```powershell
   Get-FileHash .\ElosDoVazio_3D_Demo_Windows.zip -Algorithm SHA256
   Get-Content .\ElosDoVazio_3D_Demo_Windows.zip.sha256
   ```
4. Extraia o `.zip` e execute **`ElosDoVazio_3D_Demo_Setup.exe`** (instalador nativo Inno Setup 6 com atalhos e desinstalador — **não precisa do Godot instalado!**).
   - SHA-256 do `.zip` (`89.86 MB`): `16c7e010b0fae049f4b8573ab736d14347e356138fee7120041509db027d447a`
   - SHA-256 do `Setup.exe` (`89.42 MB`): `05b7df798cbaee57ba167a92b40feef471da25872be098c02989810ee142bd42`
   - O código-fonte do instalador (`installer\ElosDoVazio_Demo.iss`) também acompanha o pacote.

### Requisitos Mínimos
- **SO:** Windows 10 / 11 (64-bit)
- **RAM:** 4 GB (8 GB recomendado)
- **GPU:** OpenGL 3.3 (`GL Compatibility`)
- **Disco:** ~500 MB livres

---

## ⚔️ Destaques da Demo

- **Abertura Oficial:** Godot Engine 4 → GozyGrid Studios / Casa da Foto Studio → **Elos do Vazio** (`logo_jogo`) com fade suave e pulo após o 1º quadro.
- **Início Solo + Recrutamento:** Comece com o Cavaleiro **Avel** e desbloqueie **Nara** e **Silas** na história.
- **Mundo Aberto Contínuo:** Vila das Marés viva (8 NPCs), biomas interligados sem teleporte (`WorldStreamer`) e portões físicos ligados às missões (`QuestGate3D`).
- **4 Criptas/Cavernas & Mega-Dungeon:** *Cripta dos Ossos*, *Forja Submersa*, *Caldeira do Dragão* e *Cidadela do Vazio* (9 câmaras + elevadores mecânicos).
- **Combate Reativo (estilo *Expedition 33*):**
  - PA (`0–9`) e **QTEs encadeados contínuos por golpe** sem reset de animação.
  - Telegraphs claros: **brilho dourado (Salto)**, **golpe rápido (Esquiva)** e **câmera lenta (Parry)**.
  - **Contra-ataque** ao aparar **75%+** do combo inimigo.
  - **Sem limite de tentativas** (zero contador de vidas / zero bloqueio por falha).
- **Suporte a Controle:** Xbox, PlayStation e XInput com ícones dinâmicos.

---

## 🎮 Controles

| Ação | Teclado / Mouse | Controle (Xbox / PS) |
|---|---|---|
| Mover / Navegar | `WASD` / Setas | Analógico Esq. / D-Pad |
| Interagir / Falar / Pescar | `E` | `Y` / `△` |
| Primeiro Golpe / Confirmar QTE | `F` / Clique Esq. | `X` / `□` |
| Parry (Aparar) | `Q` / Clique Dir. | `RB` / `R1` |
| Esquiva | `Shift` | `B` / `○` |
| Salto (brilho dourado) | `Espaço` | `A` / `✕` |
| Mira em Ponto Fraco | `T` | `LT` / `L2` |
| Trocar Aliado Ativo | `V` | `L3` |
| Equipe / Acampamento / Guia | `P` / `K` / `G` | D-Pad Cima / Baixo / Esq. |
| Menu / Pausa | `Tab` / `Esc` | `Start` |
| Salvar / Carregar Rápido | `F5` / `F9` | — |

---

## 📜 Créditos Preservados

- **Direção e Desenvolvimento:** GoKaio · GozyGrid Studios · Casa da Foto Studio
- **Repositório Base:** https://github.com/GoKaio/elos-do-vazio
- **Música e SFX:** Brandon Morris, Justin Nichol, Clint Bellanger, Flare Team / OpenGameArt (ver `CREDITOS_AUDIO.txt`)
- **Modelos 3D & Animações:** KayKit (Kay Lousberg, CC0) e Quaternius (CC0)
- **Assets 2D/UI & Materiais PBR:** Kenney (CC0) e Poly Haven (CC0)
- **Engine:** Godot Engine 4.7 (`GL Compatibility`)

---

*Veja o histórico completo em [`CHANGELOG_DEMO.md`](CHANGELOG_DEMO.md).*
