# Critérios de comparação

Cada critério tem uma pergunta concreta. A nota vai de 1 (fraco) a 5 (forte) e sempre vem com a justificativa. Critérios marcados **[medido]** são preenchidos com dados de `scripts/monitor.sh`; os demais são avaliação qualitativa.

## 1. Reprodutibilidade e configuração

**Pergunta:** consigo recriar exatamente o mesmo sistema em outra máquina, só com arquivos de texto?

- Sistema declarativo (o estado desejado descrito em arquivos) ganha nota alta.
- Configuração feita por comandos e edição manual ganha nota baixa, mesmo com boa documentação.

## 2. Reversão de mudanças

**Pergunta:** se uma atualização quebrar algo, quão fácil é voltar ao estado anterior, e quanto tempo leva?

- Gerações (versões do sistema que podem ser selecionadas no boot) e instantâneos de sistema de arquivos contam.
- Atualizar sem poder reverter exige reinstalação ou restauração de backup.

## 3. Isolamento entre pacotes

**Pergunta:** instalar ou atualizar um pacote pode quebrar outro?

- Dependências gerenciadas por caminho único (cada versão em seu próprio lugar) reduzem conflitos.
- Bibliotecas compartilhadas em um único lugar são mais simples, mas têm mais risco de quebra.

## 4. Atualizações e ciclo de vida

**Pergunta:** quanto tempo cada versão recebe correções de segurança, e com que frequência as mudanças grandes chegam?

- Modelo de lançamento fixo com suporte longo: estabilidade previsível.
- Modelo contínuo (rolling release): recursos novos sempre, com mais chance de quebra.

## 5. Amplitude de pacotes

**Pergunta:** os programas que eu uso existem, e em versão razoável?

- Medir pelo número de pacotes no repositório oficial, e pela presença de repositórios comunitários.
- Software proprietário e drivers também contam.

## 6. Curva de aprendizado

**Pergunta:** uma pessoa com experiência em Linux, mas não naquele sistema, consegue resolver um problema comum em uma tarde?

## 7. Documentação e comunidade

**Pergunta:** quando dá problema, acho a solução pesquisando?

## 8. Hardware e drivers

**Pergunta:** placas de vídeo, Wi-Fi, impressoras e periféricos funcionam sem trabalho extra?

- Teste com o hardware real de quem vai usar.

## 9. Desempenho em repouso **[medido]**

**Pergunta:** quanto de RAM e CPU o sistema usa parado, com um ambiente gráfico típico?

- Medir: RAM usada, CPU média, número de processos, tempo de boot.
- Repetir em condições iguais: mesmo ambiente gráfico, mesmo tempo depois do boot (5 minutos).

## 10. Uso de disco **[medido]**

**Pergunta:** quanto espaço o sistema base ocupa, e como cresce com o tempo?

- Medir o tamanho da instalação base e o crescimento depois de atualizações e instalações.
- Sistemas com armazenamento por caminho único (como o Nix store) crescem e precisam de coleta de lixo.

## 11. Segurança por padrão

**Pergunta:** o que vem ativado, e o que precisa de configuração manual?

- Firewall, atualizações automáticas, confinamento de aplicativos, criptografia de disco.

## 12. Adequação a uso

**Pergunta:** para qual tipo de tarefa esse sistema é a escolha natural?
