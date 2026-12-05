# Web Export Spike

PROTOTYPE - NOT FOR PRODUCTION

## Hipótese

O Godot 4.7.2 exportado para web (renderer Compatibility) carrega rápido o bastante e roda bem no navegador do celular em paisagem para servir de base da demo de Necromancia Corporativa.

Plano completo, limites e regra de decisão: [`production/spikes/web-export-spike-plan.md`](../../production/spikes/web-export-spike-plan.md).

## Como rodar

Ainda não há cena. Pré-requisitos (veja o plano): Godot 4.7.2, export templates e um preset **Web**.

```text
godot --path prototypes/web-export-spike            # abrir no editor
godot --headless --path prototypes/web-export-spike --export-release "Web" export/index.html
```

O nome do preset (`"Web"`) é o padrão do Godot; confirme o seu em `export_presets.cfg`. O build exportado fica em `export/` (ignorado pelo git).

## Estrutura

```text
prototypes/web-export-spike/
├── README.md        este arquivo (hipótese, como rodar, status, findings)
├── RESULTS.md       tabela de medições, preenchida durante o teste
├── project.godot    projeto separado do projeto principal da raiz
├── scenes/          a cena única do spike
├── scripts/         scripts GDScript do spike
├── assets/          pixel art e som de teste
└── export/          saída do export web (não versionada)
```

## Status

`planejado` (ainda sem cena nem export). Atualizar para `em andamento` ou `concluído`.

## Findings

Nenhum ainda. Preencher quando o spike terminar: resultado por limite do plano, decisão (passa, no limite ou falha) e link para o ADR da stack da demo.
