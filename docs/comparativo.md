# Comparativo: NixOS e outros sistemas Linux

> **Aviso de versão.** As informações abaixo são avaliações gerais de cada sistema e de seu modelo de lançamento. Versões, datas de suporte e números de pacotes mudam, então confira os dados atuais antes de tomar uma decisão. Os campos marcados com **[medido]** devem vir de `resultados/`, não de estimativas.

## Visão geral

| Sistema | Modelo de atualização | Gerenciador de pacotes | Configuração | Reversão |
|---|---|---|---|---|
| **NixOS** | Canais de lançamento semestrais, com atualização contínua no canal instável | Nix (`/nix/store`, caminhos com hash) | Declarativa (Nix, com flakes) | Gerações no boot, nativa |
| **Debian** | Lançamento estável a cada ~2 anos | APT / dpkg | Manual, com arquivos de texto | Por instantâneos (Btrfs/Timeshift), externo |
| **Ubuntu LTS** | Lançamento a cada 2 anos, suporte longo | APT / dpkg, Snap | Manual | Por instantâneos (Timeshift/ZFS), externo |
| **Fedora** | Lançamento a cada ~6 meses | DNF / RPM | Manual | Variantes "atomic" com rpm-ostree, reversão nativa |
| **Arch Linux** | Contínuo (rolling release) | pacman, AUR | Manual | Por instantâneos (Btrfs/Snapper), externo |
| **Alpine** | Lançamentos semestrais | apk | Manual, com OpenRC | Por instantâneos, externo |
| **Guix System** | Contínuo, com canais | Guix (funcional, parecido com Nix) | Declarativa (Guile) | Gerações no boot, nativa |

## Pontos fortes e fracos

### NixOS

- **Forte:** reprodutibilidade. A configuração inteira fica em arquivos, e o mesmo `flake` gera o mesmo sistema.
- **Forte:** reversão. Cada `nixos-rebuild switch` cria uma geração, e o boot pode voltar a qualquer uma delas.
- **Forte:** isolamento. Duas versões de uma biblioteca podem coexistir sem conflito.
- **Fraco:** curva de aprendizado. A linguagem Nix e o modelo do sistema exigem tempo, e a documentação oficial já foi mais fragmentada.
- **Fraco:** programas fora do padrão, como alguns binários proprietários e drivers, às vezes precisam de ajuste manual.
- **Fraco:** o `/nix/store` cresce; é preciso coleta de lixo periódica (`nix-collect-garbage`).

### Debian

- **Forte:** estabilidade e previsibilidade. Muito usado em servidores.
- **Forte:** repositório grande e documentação madura.
- **Fraco:** pacotes da versão estável podem estar bem atrasados; quem quer versões novas usa backports ou outra fonte.

### Ubuntu LTS

- **Forte:** suporte longo e grande comunidade. Drivers e documentação fáceis de achar.
- **Forte:** instalação e uso desktop simples.
- **Fraco:** partes do sistema (como Snap) são controversas para parte dos usuários, e a integração com a Canonical traz decisões que nem todos querem.

### Fedora

- **Forte:** tecnologias novas chegam cedo (Wayland, systemd, PipeWire), com base em upstream.
- **Forte:** variantes "atomic" tratam o sistema base como imagem, com reversão.
- **Fraco:** ciclo curto; é preciso atualizar com frequência.

### Arch Linux

- **Forte:** versões novas o tempo todo, e documentação (a Arch Wiki) excelente, útil mesmo em outras distribuições.
- **Forte:** AUR com praticamente qualquer programa.
- **Fraco:** exige atenção. Atualizações podem quebrar algo, e o usuário precisa ler as notas de atualização.

### Alpine

- **Forte:** tamanho pequeno e base muito enxuta. Padrão em muitas imagens de contêiner.
- **Forte:** usa `musl`, o que simplifica a imagem, mas nem todo software compila sem ajuste.
- **Fraco:** menos pacotes desktop e menos drivers prontos.

### Guix System

- **Forte:** mesma ideia de reprodutibilidade e gerações do Nix, com software 100% livre.
- **Fraco:** repositório menor, e ainda menos suporte a hardware proprietário.

## Perguntas para decidir

1. Preciso reproduzir o mesmo sistema em mais de uma máquina? → NixOS ou Guix.
2. Quero um sistema que quase nunca me dê trabalho? → Debian ou Ubuntu LTS.
3. Quero versões novas e tenho tempo para acompanhar mudanças? → Arch ou Fedora.
4. Preciso de algo mínimo para contêiner ou servidor pequeno? → Alpine.
5. Preciso de um sistema para desenvolver e estou disposto a aprender um modelo novo? → NixOS.

## Resultados medidos

Preencha a partir de `resultados/` com a mediana de três rodadas.

| Sistema | RAM em repouso (MB) | CPU em repouso (%) | Processos | Tempo de boot | Uso de disco base |
|---|---|---|---|---|---|
| NixOS | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
| Debian | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
| Ubuntu LTS | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
| Fedora | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
| Arch Linux | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
| CachyOS (Arch) | **[medido]** | **[medido]** | **[medido]** | **[medido]** | **[medido]** |
