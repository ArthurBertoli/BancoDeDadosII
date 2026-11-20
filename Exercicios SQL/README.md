# Exercícios SQL: Funções e Gatilhos

> Projeto da disciplina **Banco de Dados II** — Ciência da Computação, UDESC.

## Sobre

Exercícios de funções e gatilhos (triggers) em PL/pgSQL sobre o banco de uma **oficina mecânica**, com as tabelas `mecanico`, `cliente`, `setor`, `veiculo` e `conserto`. O esquema (deduzido das consultas dos exercícios) e alguns dados de exemplo estão em `oficina_schema.sql`.

## Conteúdo

### Esquema (`oficina_schema.sql`)

| Tabela | Colunas |
|--------|---------|
| `setor` | `cods` (PK), `nome` |
| `mecanico` | `codm` (PK), `cpf`, `nome`, `idade`, `endereco`, `cidade`, `funcao`, `cods` (FK → `setor`) |
| `cliente` | `codc` (PK), `cpf`, `nome`, `idade`, `endereco`, `cidade` (o CPF pode se repetir) |
| `veiculo` | `codv` (PK), `renavam`, `modelo`, `marca`, `ano`, `quilometragem`, `codc` (FK → `cliente`) |
| `conserto` | `codm` (FK), `codv` (FK), `data`, `hora`; PK (`codm`, `codv`, `data`); cada conserto dura 1 hora |

O script recria as tabelas do zero (`DROP TABLE IF EXISTS`) e insere dados de exemplo com CPFs válidos.

### Funções (`funcaoEx.txt`)

1. `insere_mecanico`: insere um mecânico (função em SQL).
2. `remove_mecanico`: exclui um mecânico e retorna o número de linhas afetadas (`GET DIAGNOSTICS ... ROW_COUNT`).
3. `atualiza_clientes`: uma única função para `INSERT`, `UPDATE` ou `DELETE` de clientes.
4. `cadastra_setores`: limita o cadastro a no máximo 10 setores.
5. `cadastro_consertos`: permite no máximo 3 consertos por mecânico no mesmo dia.
6. `media`: média geral de idade de mecânicos e clientes, arredondada para 2 casas.
7. `exclusao`: exclusão genérica em `setor`, `mecanico`, `cliente` ou `veiculo`, com SQL dinâmico (`EXECUTE` + `format`).
8. `exclui_cpf`: remove clientes com CPF repetido, mantendo o cadastro de menor `codc` para cada CPF.
9. `validacpf`: verifica os dois dígitos verificadores do CPF (aceita com ou sem pontuação e rejeita sequências repetidas).
10. `horas_extras`: horas extras de um mecânico em um mês (consertos do mês × 1 hora, menos 160 horas).

### Gatilhos (`gatilhosEx.txt`)

1. `valida_clientes`: impede inserir ou atualizar clientes com CPF repetido.
2. `valida_mecanico`: impede mecânicos com menos de 20 anos.
3. `new_cods`: atribui um `cods` sequencial (sequence `setor_cods_seq`) a novos setores.
4. `verificacao_cpf`: impede CPF inválido em mecânico ou cliente (usa a função `validacpf` do exercício 9 de funções).
5. `mec_funcao`: impede remover ou alterar o último mecânico de uma função.
6. `atualiza_cliente`: replica inserções, atualizações e remoções de mecânicos na tabela de clientes.
7. `verifica_horas_extras` + `calculaHoraExtra`: bloqueia consertos de mecânicos com mais de 20 horas extras no mês.
8. `impedir_agendamento`: impede mais de um conserto no mesmo setor (o setor do mecânico) na mesma data e hora.

Cada gatilho vem acompanhado de comentários de planejamento (onde, quando, nível e operações) e de pequenos testes.

## Tecnologias

- PostgreSQL / PL/pgSQL

## Estrutura

```
Exercicios SQL/
├── oficina_schema.sql  # tabelas e dados de exemplo da oficina mecânica
├── funcaoEx.txt        # funções (stored procedures)
└── gatilhosEx.txt      # funções de gatilho e triggers
```

## Como executar

Em um banco vazio, execute os arquivos nesta ordem (o gatilho 4 depende da função `validacpf` de `funcaoEx.txt`):

```bash
createdb -U postgres oficina
psql -U postgres -d oficina -f oficina_schema.sql
psql -U postgres -d oficina -f funcaoEx.txt
psql -U postgres -d oficina -f gatilhosEx.txt
```

Cada exercício vem seguido de testes. Os que estão comentados com "deve falhar" geram um erro de propósito para mostrar a regra funcionando; o `psql` mostra o erro e continua. Para repetir tudo, rode de novo a sequência a partir de `oficina_schema.sql`, que recria as tabelas e as sequências.

## Autores

- Arthur Bertoli
