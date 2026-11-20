# Exercícios SQL: Funções e Gatilhos

> Projeto da disciplina **Banco de Dados II** — Ciência da Computação, UDESC.

## Sobre

Exercícios de funções e gatilhos (triggers) em PL/pgSQL sobre o banco de uma **oficina mecânica**, com as tabelas `mecanico`, `cliente`, `setor`, `veiculo` e `conserto`. O script de criação dessas tabelas não está neste diretório.

## Conteúdo

### Funções (`funcaoEx.txt`)

1. `insere_mecanico`: insere um mecânico (função em SQL).
2. `remove_mecanico`: exclui um mecânico e retorna o número de linhas afetadas (`GET DIAGNOSTICS ... ROW_COUNT`).
3. `atualiza_clientes`: uma única função para `INSERT`, `UPDATE` ou `DELETE` de clientes.
4. `cadastra_setores`: limita o cadastro a no máximo 10 setores.
5. `cadastro_consertos`: impede mais de 3 consertos por mecânico no mesmo dia.
6. `media`: média geral de idade de mecânicos e clientes, arredondada para 2 casas.
7. `exclusao`: exclusão genérica em qualquer tabela, com SQL dinâmico (`EXECUTE`).
8. `exclui_cpf`: remove clientes com CPF repetido, mantendo um cadastro por CPF.
9. e 10. Validação de CPF e cálculo de horas extras: apenas os enunciados.

### Gatilhos (`gatilhosEx.txt`)

1. `valida_clientes`: impede inserir ou atualizar clientes com CPF repetido.
2. `valida_mecanico`: impede mecânicos com menos de 20 anos.
3. `new_cods`: atribui um `cods` sequencial (sequence `setor_cods_seq`) a novos setores.
4. `verificacao_cpf`: impede CPF inválido em mecânico ou cliente (usa uma função `validacpf` que não está no arquivo).
5. `mec_funcao`: impede remover ou alterar o último mecânico de uma função.
6. `atualiza_cliente`: replica inserções, atualizações e remoções de mecânicos na tabela de clientes.
7. `verifica_horas_extras` + `calculaHoraExtra`: bloqueia consertos de mecânicos com mais de 20 horas extras no mês.
8. `impedir_agendamento`: impede mais de um conserto no mesmo setor e horário.

Cada gatilho vem acompanhado de comentários de planejamento (onde, quando, nível e operações).

> Observação: os arquivos são rascunhos dos exercícios. Alguns itens estão incompletos ou têm erros de sintaxe; por exemplo, a função 3 está marcada como "Errada", a função 8 está incompleta e o gatilho 6 não tem o `CREATE TRIGGER`.

## Tecnologias

- PostgreSQL / PL/pgSQL

## Estrutura

```
Exercicios SQL/
├── funcaoEx.txt      # funções (stored procedures)
└── gatilhosEx.txt    # funções de gatilho e triggers
```

## Como executar

Com o banco da oficina mecânica já criado, cole cada bloco no `psql` ou no pgAdmin e execute-o separadamente:

```bash
psql -U postgres -d <banco>
```

## Autores

- Arthur Bertoli
