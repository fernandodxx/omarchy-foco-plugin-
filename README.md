# 🍅 Foco — Pomodoro para Omarchy

Um widget de barra e painel para sessões de foco no estilo Pomodoro, inspirado no
Focus Mode do ChromeOS. Escolha a duração da sessão, ative o Não Perturbe e
acompanhe o tempo com um anel de progresso minimalista que segue o tema ativo
do seu Omarchy.

<img width="261" height="24" alt="screenshot-2026-08-26_12-11-35" src="https://github.com/user-attachments/assets/02df2c25-8e1b-4846-b06f-8ced232a4a79" />
<br>
<img width="303" height="366" alt="screenshot-2026-08-26_12-11-07" src="https://github.com/user-attachments/assets/806e38df-6470-43de-9913-e28a98d250b7" />



## Funcionalidades

- **Duração personalizável**: digite qualquer tempo (1–180 min) ou use os
  atalhos rápidos de 15 / 25 / 30 min
- **Intervalo configurável**: defina quantos minutos de pausa vêm depois da
  sessão de foco
- **Não Perturbe integrado**: ativa e desativa o DND do sistema
  automaticamente no início e no fim da sessão
- **Notificação + som ao terminar**: um aviso de desktop e um som tocam ao
  fim de cada fase (foco → pausa, pausa → fim da sessão)
- **Anel de progresso circular** mostrando o tempo restante, direto na barra
  e no painel
- **Visual neutro e integrado ao tema**: usa os tokens de cor do Omarchy
  (`Color.popups.*`, `Color.accent`) em vez de cores fixas, então se adapta a
  qualquer tema instalado

## Instalação

```bash
omarchy plugin add https://github.com/SEU-USUARIO/omarchy-foco-plugin
```

Depois, habilite o widget na barra:

```bash
omarchy plugin enable foco.clock
omarchy bar plugin add foco.clock
```

## Como usar

1. Clique no ícone 🍅 na barra
2. Escolha a duração da sessão (chips rápidos ou o campo de tempo
   personalizado)
3. Defina o tempo do intervalo, se quiser algo diferente de 5 min
4. Ative "Não perturbe durante a sessão" se desejar
5. Clique em **Iniciar**

Durante a sessão, clique no anel pra pausar/retomar, ou em "Encerrar sessão"
pra parar antes do tempo.

## Requisitos

- Omarchy Quattro (arquitetura de plugins com `manifest.json`)
- `notify-send` (notificações de desktop — já vem com a maioria das
  instalações do Omarchy)
- `paplay` (som de aviso — PipeWire/PulseAudio, padrão no Omarchy) e o pacote
  `sound-theme-freedesktop` para o som padrão usado
  (`/usr/share/sounds/freedesktop/stereo/complete.oga`). Se o som não tocar,
  troque o caminho em `BarWidget.qml` (função `playSound`) por qualquer
  arquivo `.oga`/`.ogg` disponível em `/usr/share/sounds/`.

## Remoção

```bash
omarchy bar plugin remove foco.clock
omarchy plugin remove foco.clock
```

## Estrutura do plugin

```
foco.clock/
├── manifest.json     # metadados e pontos de entrada do plugin
├── BarWidget.qml      # ícone/tempo na barra + lógica do timer
└── Panel.qml          # painel: tela de configuração e tela do timer
```

## Licença

MIT — veja [LICENSE](LICENSE).
