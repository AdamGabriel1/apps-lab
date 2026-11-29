# apps-lab

Laboratório de comparação entre sistemas operacionais Linux, com foco no **NixOS**, que é configurado no repositório [projeto-nix](../projeto-nix).

A ideia é responder, com critérios e dados medidos, uma pergunta concreta: **o NixOS vale a troca, e para quem?** Compara-se o NixOS com Debian, Ubuntu LTS, Fedora, Arch e Alpine, além de Guix System, e registram-se medições de repouso em cada um.

## Conteúdo

| Caminho | O que é |
|---|---|
| `docs/criterios.md` | Os 12 critérios de comparação, com a pergunta que cada um responde |
| `docs/metodologia.md` | Como medir de forma justa: mesmo hardware, instalação limpa, rodadas repetidas |
| `docs/comparativo.md` | A comparação em si: modelo de atualização, pontos fortes e fracos, perguntas para decidir |
| `scripts/monitor.sh` | Mede CPU, RAM, swap, carga, processos, temperatura e GPU ao longo do tempo, em CSV |
| `resultados/` | Uma pasta por medição, com o nome do sistema e a data |

## Como medir um sistema

```sh
scripts/monitor.sh -d 600 -i 5 -o resultados/nixos-cinnamon-$(date +%Y%m%d)
```

Não precisa de root. Depois de medir, preencha a tabela de resultados em `docs/comparativo.md` com a mediana de três rodadas.

Opções:

| Opção | Padrão | Descrição |
|---|---|---|
| `-d` | 60 | Duração total, em segundos |
| `-i` | 1 | Intervalo entre amostras, em segundos |
| `-o` | `resultados/<host>-<data>` | Pasta de saída |

## Desenvolvimento

```sh
make check   # sintaxe dos scripts e uma medição curta de teste
```

## Licença

MIT. Veja [LICENSE](LICENSE).
