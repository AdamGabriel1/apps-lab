# Metodologia

Como os dados deste repositório são produzidos, para que dois sistemas possam ser comparados com justiça.

## Regras gerais

1. **Mesmo hardware.** A mesma máquina, ou máquinas idênticas, para todos os sistemas.
2. **Instalação limpa.** Cada sistema é instalado do zero, sem restaurar configuração de outro.
3. **Ambiente gráfico equivalente.** O mesmo ambiente de trabalho (por exemplo, Cinnamon), instalado do jeito recomendado por cada sistema.
4. **Mesmo tempo de repouso.** Medir sempre 5 minutos depois do login, sem aplicativos abertos.
5. **Três rodadas** de medição de 10 minutos, reportando a mediana.
6. **Registrar a versão exata** de cada sistema, kernel e ambiente gráfico.

## Como medir

```sh
scripts/monitor.sh -d 600 -i 5 -o resultados/nixos-25.11-cinnamon
```

Isso gera:

- `metricas.csv`: uma amostra por intervalo, com CPU, RAM, swap, carga, processos, temperatura e GPU (se houver).
- `sistema.txt`: distribuição, kernel, CPU, memória, init e tempo de boot.

Para o tamanho da instalação base:

```sh
du -sh /usr /var /nix/store 2>/dev/null   # o que existir na distribuição
df -h /                                    # uso total do disco
```

## Limites da medição

- Uma máquina só não representa todo o hardware. Diga sempre qual foi a máquina.
- Medição em repouso não mostra desempenho sob carga. Para isso, use um benchmark fixo de compilação ou similar, e registre o comando.
- Temperatura e GPU dependem do hardware e do driver. Campos vazios não significam erro.
- Os dados de repouso são pouco sensíveis ao sistema. As diferenças grandes costumam estar no uso de disco, no tempo de boot e na facilidade de manutenção, que são avaliados qualitativamente.

## Pasta `resultados/`

Cada medição fica em uma pasta própria, com o nome do sistema e a versão. O script não apaga nada existente: uma pasta nova para cada execução.
