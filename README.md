# ShareTube

Compartilhamento de tela P2P em tempo real, tipo Discord. Sem servidor próprio, sem instalação.

- **Vídeo vai direto máquina → máquina** (WebRTC). Não passa por servidor nenhum.
- **Signaling** usa o servidor público e gratuito do PeerJS — só pra os dois lados se acharem.
- **Latência típica:** 100–250ms em conexão direta.
- Windows + Chrome ou Edge.

---

## Como usar

**Você:** clica em `start.bat` → abre o navegador → copia seu código (`st-xxxxxx`).

**Seu amigo:** abre o mesmo link/arquivo → cola seu código em **Conectar**.

**Você:** clica em **Compartilhar tela + áudio**.

No diálogo do Chrome:
1. Escolha a aba **"Tela inteira"**
2. ✅ Marque **"Compartilhar áudio do sistema"** ← sem isso não vai áudio

Pronto. Os dois podem transmitir ao mesmo tempo — cada um vê a tela do outro.

---

## Detalhes que importam

### Áudio só funciona em "Tela inteira"
O Chrome no Windows não oferece áudio do sistema quando você compartilha uma **janela** específica — só na tela inteira. É limitação do navegador.

### Jogo aparecendo preto?
Use **"Fullscreen em janela" / "Borderless"** nas opções gráficas do jogo. Fullscreen exclusivo bloqueia a captura.

### O rodapé de cada vídeo mostra a telemetria real
```
1280x720 / 30fps / 3.8 Mbps / latência ~140ms (rtt 60 + buffer 55) / direto
```
- **`direto`** (verde) = conexão P2P, latência mínima. É o que você quer.
- **`via relay`** (amarelo) = caiu num servidor TURN público porque o NAT bloqueou a conexão direta. Funciona, mas soma latência e depende de um relay gratuito instável. Comum em quem está atrás de CGNAT (Vivo, Claro).

Se aparecer `via relay` sempre, o próximo passo é trocar o TURN público por um TURN gratuito da Cloudflare (1 TB/mês grátis, precisa só criar conta).

### Quantos amigos cabem
O limite é o seu **upload**, não o código. Cada espectador consome uma cópia inteira do stream:

| Espectadores | Upload necessário (720p30) |
|---|---|
| 1 | ~4 Mbps |
| 2 | ~8 Mbps |
| 3 | ~12 Mbps |
| 4 | ~16 Mbps |

Meça o seu em [fast.com](https://fast.com) e escolha a qualidade de acordo. A opção **720p / 2,5 Mbps** existe pra upload fraco.

---

## Publicar (pra não depender do start.bat)

Assim vira só um link — seu amigo não baixa nada.

**GitHub Pages:** cria um repo, sobe `index.html`, Settings → Pages → branch `main`. Sai um `https://seuuser.github.io/sharetube/`.

**Netlify Drop:** arrasta a pasta em [app.netlify.com/drop](https://app.netlify.com/drop). Ganha uma URL na hora.

Os dois são gratuitos e servem arquivo estático — você não está hospedando servidor nenhum.

---

## Limitações conhecidas

- O servidor público do PeerJS às vezes oscila. Se o status ficar em erro, é isso — dá pra trocar por Firebase/Ably em ~30min.
- O TURN público (`openrelay`) não tem garantia de disponibilidade.
- Sem chat, sem senha na sala, sem reconexão automática se o peer cair. É protótipo.
- Compartilhar janela específica funciona, mas sem áudio (limitação do Chrome).
