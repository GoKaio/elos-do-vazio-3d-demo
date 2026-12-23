# Roteiro e Storyboard — Trailer Oficial da Demo 3D (`Elos do Vazio`)

**Duração alvo:** ~50 segundos (1280×720 @ 30 fps, 16:9 H.264 MP4, áudio AAC 48 kHz estéreo)  
**Identidade:** GoKaio · GozyGrid Studios · Casa da Foto Studio  
**Assets de marca usados:**
- `res://assets/ui/brand/logo_studio.png` (GozyGrid Studios)
- `res://assets/ui/brand/logo_jogo.png` (Elos do Vazio)

---

## Linha do Tempo Sincronizada (Beat Sheet)

| Tempo | Cena / Ato | Câmera & Ação | Overlay / Texto | Áudio / SFX |
|---|---|---|---|---|
| `00:00 – 00:01.8` | **Abertura Godot** | Cartela dark mode com emblema Godot Engine 4 | `FEITO COM GODOT ENGINE 4` | `ui_hover` + entrada suave |
| `00:01.8 – 00:03.6` | **Cartela de Estúdio** | `logo_studio.png` centralizado + linha âmbar/esmeralda | `GOKAIO · GOZYGRID STUDIOS · CASA DA FOTO STUDIO` | `ui_page` |
| `00:03.6 – 00:06.0` | **Logo do Jogo** | `logo_jogo.png` centralizado em destaque | `VERSÃO DEMO 3D` | `arcane` + fade para o mundo |
| `00:06.0 – 00:13.0` | **Ato I — Vila das Marés** | Avel caminha pela praça viva com NPCs e tochas quentes | `VILA DAS MARÉS / INÍCIO SOLO` | `safe_room_theme` + `tides` |
| `00:13.0 – 00:18.5` | **Ato II — Iria & Acampamento** | Diálogo rápido com Iria + corte para fogueira e equipe (`Nara` e `Silas`) | `RECRUTAMENTO & BUILDS` | `camp_theme` + `embers` |
| `00:18.5 – 00:24.5` | **Ato III — Mundo Aberto Contínuo** | Câmera panorâmica sem teleporte (`WorldStreamer`) revelando biomas, ruínas e entrada de cripta | `MUNDO ABERTO 3D / SEM TELEPORTE` | `dungeon_theme` + `crypt_bell` |
| `00:24.5 – 00:32.0` | **Ato IV — Cripta & Combate E33** | Batalha real com HUD estilo *Expedition 33*: Avel encadeia **Corte Lumina** (QTEs contínuos `Perfeito!`) | `QTE ENCADEADO · COMBATE REATIVO` | `battle_theme` + `blade` + `perfect` |
| `00:32.0 – 00:36.5` | **Ato V — Caldeira do Dragão** | Travelling na caverna vulcânica revelando o **Draco Ancião do Abismo** | `CALDEIRA / DRACO ANCIÃO DO ABISMO` | `dragon_roar` + `boss_theme` |
| `00:36.5 – 00:46.5` | **Ato VI — Clímax contra o Boss** | Mira em Ponto Fraco (Nara), telegraph de defesa + Parry cronometrado + Dança dos Ossos (Silas) | — (HUD 100% visível) | `parry_glint` + `parry` + `counter` + `bones` |
| `00:46.5 – 00:52.0` | **Encerramento & CTA** | Fogueira calma, `logo_jogo.png` em destaque e créditos preservados | `DEMO DISPONÍVEL NO GITHUB` | Fade-out de `Master` |

---

## Captura Automatizada (16:9 — GitHub Release)

O projeto já inclui o gravador determinístico via **Godot Movie Maker + PyAV**:

```powershell
python "godot_remake\tools\record_trailer.py" "C:\Ferramentas\Godot\Godot_v4.7.2-stable_win64.exe"
```

Saída gerada automaticamente:
- Vídeo final: `release_demo/ElosDoVazio_3D_Demo_Trailer.mp4` (cópia também em `godot_remake/docs/`)
- Thumbnail para GitHub README: `release_demo/docs/trailer/trailer_thumb.png`

---

## Exportação Vertical (9:16 — Instagram Reels / Stories)

Para publicar no Instagram Reels ou Stories (`1080×1920`, H.264, `yuv420p`, 30 fps) sem cortar o HUD:

```bash
# Opção recomendada: fundo desfocado + vídeo 16:9 nítido centralizado
ffmpeg -i release_demo/ElosDoVazio_3D_Demo_Trailer.mp4 \
  -vf "split[bg][fg];[bg]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=24:4[bgb];[fg]scale=1080:-2[fgs];[bgb][fgs]overlay=(W-w)/2:(H-h)/2" \
  -c:v libx264 -crf 20 -preset medium -pix_fmt yuv420p -c:a aac -b:a 192k \
  release_demo/ElosDoVazio_3D_Demo_Reels_9x16.mp4
```

Para **Story** curto (15s), recorte o trecho de clímax com `-ss 00:00:32 -t 15` e adicione o **Sticker de Link** apontando para a página de Releases no GitHub.
