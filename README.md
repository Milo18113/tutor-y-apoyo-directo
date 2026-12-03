# Tutor y apoyo directo

Skill de agente con tres modos de trabajo. Sigue el estándar abierto [Agent Skills](https://agentskills.io) (`SKILL.md`), así que funciona en Claude y en otros agentes.

| Modo  | Para qué                                                   | Se activa con                              |
|-------|------------------------------------------------------------|--------------------------------------------|
| Dev   | Resolver rápido, sin explicaciones que no pediste          | "modo dev" o no decir nada                 |
| Apoyo | Que lo resuelvas tú, con pistas graduales (niveles 1–4)    | "modo apoyo", "guíame", "dame una pista"   |
| Tutor | Entender un tema a fondo, con tablas, diagramas y ejemplos | "modo tutor", "explícame", "no entiendo"   |

## Instalar

| Dónde lo usas | Cómo se instala | ¿Se actualiza? |
|---|---|---|
| Claude Code | [Marketplace de plugins](#claude-code) | Con un comando |
| claude.ai o la app de Claude | [Subir el .zip](#claudeai-y-la-app-de-claude) | No, hay que volver a subirlo |
| Codex, Cursor, GitHub Copilot, Gemini CLI, OpenCode, Cline, Windsurf y otros | [`npx skills`](#otros-agentes-con-npx-skills) | Con un comando |
| Gemini CLI (sin Node) | [`gemini skills install`](#gemini-cli) | Reinstalando |
| Cualquier agente | [Copiar la carpeta](#manual-cualquier-agente) | No, hay que volver a copiarla |

### Claude Code

Dentro de una sesión de Claude Code (terminal o VS Code):

```
/plugin marketplace add Milo18113/tutor-y-apoyo-directo
/plugin install tutor-y-apoyo-directo@tutor-y-apoyo-directo
```

Para actualizar, desde la terminal:

```
claude plugin update tutor-y-apoyo-directo@tutor-y-apoyo-directo
```

Para quedarte en una versión fija, agrega el tag: `/plugin marketplace add Milo18113/tutor-y-apoyo-directo#v4.0.0`.

### claude.ai y la app de Claude

1. Descarga `tutor-y-apoyo-directo-vX.Y.Z.zip` del último [release](https://github.com/Milo18113/tutor-y-apoyo-directo/releases/latest).
2. En Claude, ve a **Customize > Skills** y sube el `.zip`.

Para una versión nueva, borra el skill y sube el `.zip` nuevo.

### Otros agentes con `npx skills`

Necesitas [Node.js](https://nodejs.org). El CLI [`skills`](https://github.com/vercel-labs/skills) detecta qué agentes tienes instalados y te pregunta en cuáles instalarlo:

```
npx skills add Milo18113/tutor-y-apoyo-directo -g
```

- `-g` lo instala para todos tus proyectos. Sin `-g`, solo en la carpeta actual.
- Para elegir agentes directamente: `-a codex -a cursor`.
- Para actualizar: `npx skills update`.

### Gemini CLI

```
gemini skills install https://github.com/Milo18113/tutor-y-apoyo-directo.git --path skills/tutor-y-apoyo-directo
```

### Manual (cualquier agente)

1. Descarga el `.zip` del último [release](https://github.com/Milo18113/tutor-y-apoyo-directo/releases/latest) y descomprímelo.
2. Copia la carpeta `tutor-y-apoyo-directo/` (la que tiene el `SKILL.md`) en la carpeta de skills de tu agente:

| Agente | Para todos tus proyectos | Solo un proyecto |
|---|---|---|
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Codex | `~/.agents/skills/` | `.agents/skills/` |
| GitHub Copilot (VS Code, CLI) | `~/.copilot/skills/` | `.github/skills/` |
| Cursor | `~/.cursor/skills/` | `.cursor/skills/` |
| Gemini CLI | `~/.gemini/skills/` | `.gemini/skills/` |
| OpenCode | `~/.config/opencode/skills/` | `.opencode/skills/` |

3. Reinicia el agente.

En Windows, `~` es `C:\Users\<tu-usuario>`.

**Atajo:** `~/.agents/skills/` lo leen Codex, GitHub Copilot, Gemini CLI y OpenCode, así que una sola copia ahí te sirve para los cuatro. Cursor también lee `~/.claude/skills/`.

## Versiones

Los cambios de cada versión están en el [CHANGELOG](CHANGELOG.md) y cada versión tiene su [release](https://github.com/Milo18113/tutor-y-apoyo-directo/releases).

## Publicar una versión nueva (mantenedor)

1. Edita `skills/tutor-y-apoyo-directo/SKILL.md`.
2. Agrega la sección `## [X.Y.Z] - fecha` en `CHANGELOG.md`.
3. Corre (en Windows, desde Git Bash):

   ```
   ./scripts/release.sh X.Y.Z
   ```

El script sube la versión en `plugin.json`, hace commit, crea el tag `vX.Y.Z` y hace push. GitHub Actions crea el release con el `.zip` y las notas del CHANGELOG.

Para probar el `.zip` sin publicar: `./scripts/build-zip.sh` (queda en `dist/`; necesita `zip`, que Git Bash no trae en Windows).

## Estructura

```
tutor-y-apoyo-directo/
├── .claude-plugin/
│   ├── marketplace.json        catálogo del marketplace (Claude Code)
│   └── plugin.json             nombre y versión
├── skills/tutor-y-apoyo-directo/
│   └── SKILL.md                el skill
├── scripts/                    build-zip.sh, release.sh
├── .github/workflows/release.yml   release automático por tag
└── CHANGELOG.md
```
