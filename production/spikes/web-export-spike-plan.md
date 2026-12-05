# Plano do spike de export Web (Godot 4.7.2)

> **Status**: Planejado (não executado)
> **Criado**: 2026-12-05
> **Código do spike**: `prototypes/web-export-spike/`
> **Contexto**: `design/game-brief.md`, seção "Demo goal". Goal: jam. A demo web é a vitrine do jogo completo (PC e/ou app), em domínio próprio, jogável no celular em paisagem, com botão de pré-wishlist.

## Pergunta

O Godot 4.7.2 exportado para web serve de base para a demo (carregamento, celular em paisagem, hospedagem)?

## Decisão ao fim

Um de três resultados: passa, fica no limite ou falha. O resultado vai para o brief e para um ADR curto da stack da demo (`/architecture-decision`).

## Limites (provisórios, a confirmar antes do teste)

| Medida | Passa |
|---|---|
| Tamanho transferido | até 15 MB |
| Tempo até poder jogar, rede limitada a "4G rápido" | até 8 s |
| Carrega e joga, em paisagem | iPhone com Safari e Android com Chrome, em 100% das tentativas |
| Som depois do primeiro toque | toca |
| Botão de pré-wishlist | abre o formulário em outra aba |
| Maior arquivo do build | cabe no limite do host escolhido |

Todo número acima é meta, não resultado. Nada foi medido.

## O que construir

Um projeto Godot separado em `prototypes/web-export-spike/`, uma cena só, 640×360:

- grade de 24 px com pixel art de teste;
- um quadrado que anda por point and click (toque ou mouse);
- texto de 8 px e um botão com alvo de toque grande;
- um botão que toca um som, para testar áudio depois do primeiro gesto;
- um botão "Pré-wishlist" com `OS.shell_open(url)`;
- um POST de teste com `HTTPRequest`, para telemetria e CORS;
- um aviso "gire o celular" quando o aparelho estiver em retrato.

Duas variantes de escala:

- **A:** a atual, inteira em 640×360.
- **B:** não inteira, com a proporção mantida.

## Medições

Comparar contra duas bases:

- **Baseline:** o protótipo HTML/JS atual (`prototypes/necromancia-corporativa/`), medido nas mesmas condições.
- **Variantes do export Godot:** com e sem suporte a threads, e com as otimizações de tamanho disponíveis. Os nomes e efeitos das opções precisam ser conferidos na documentação da 4.7, porque `docs/engine-reference/godot/` não cobre export web.

Aparelhos: iPhone com Safari, Android de gama média ou baixa com Chrome, e desktop com Chrome, Firefox e Safari. Para cada um, registrar em `prototypes/web-export-spike/RESULTS.md`:

- tempo de carregamento e se houve tela em branco;
- FPS e travamentos;
- se o toque acerta o alvo;
- legibilidade do texto de 8 px;
- comportamento da barra do navegador em paisagem;
- o que acontece ao deixar a aba em segundo plano e voltar.

## Hospedagem de teste

Publicar o mesmo build em dois lugares:

1. Um host estático, com domínio ou subdomínio seu: checar limite por arquivo, compressão e cabeçalhos (com threads, podem ser exigidos cabeçalhos de isolamento).
2. Um rascunho no itch.io, para comparar.

## Cronograma (2 dias)

- **Antes (você):** instalar o Godot 4.7.2 e os export templates, e criar o preset **Web** (`export_presets.cfg`).
- **Dia 1:** construir a cena, exportar, medir o desktop e o baseline.
- **Dia 2:** publicar nos dois hosts e rodar nos aparelhos reais.

## Regra de decisão

- **Passa em tudo:** Godot na demo. Ajustar o `project.godot` da raiz (escala e resolução base) conforme a variante vencedora.
- **No limite** (tamanho entre 15 e 25 MB, ou um aparelho falha): mais um dia de mitigações (barra de progresso, opções de tamanho do export).
- **Falha:** a demo evolui o protótipo web atual, e o Godot fica para o jogo completo.

## Riscos do próprio spike

- Nenhum aparelho foi testado ainda.
- Com um só celular, o resultado cobre uma única plataforma. Registrar isso nos resultados.
- O `.wasm` e o limite por arquivo de cada host foram citados de memória e precisam ser verificados na documentação.

## Pendências antes do Dia 1

- [ ] Godot 4.7.2 instalado (versão padrão, sem .NET) e caminho conhecido
- [ ] Export templates 4.7.2 instalados
- [ ] Preset Web criado
- [ ] Limites desta tabela confirmados por você
- [ ] Host de teste escolhido
- [ ] Dois ou mais aparelhos disponíveis (iPhone e Android)
