# Trabalho Bandas

> Projeto da disciplina **Banco de Dados II** — Ciência da Computação, UDESC.

## Sobre

Banco de dados sobre bandas musicais: músicos, instrumentos, discos, músicas, produtores e estúdios. O trabalho tem duas partes: um esquema relacional em PostgreSQL com funções e gatilhos em PL/pgSQL (parte 3) e a exportação dos dados para coleções do MongoDB (parte 4).

## Conteúdo

### Parte 3: PostgreSQL (`trabPart3.txt`)

- **Tabelas:** `Musicos`, `Bandas`, `Instrumentos`, `Discos`, `Musicas`, `Produtores`, `Estudios` e a tabela associativa `Banda_Tem_Disco`.
- **Funções de gatilho** (`RETURNS TRIGGER`, executadas `AFTER INSERT`). Cada uma verifica se os registros relacionados existem, lança `RAISE EXCEPTION` se não existirem e emite um `RAISE NOTICE` confirmando a associação:
  - `insere_musico_toca_instrumento`: músico × instrumento
  - `associa_disco_produtor`: disco × produtor
  - `associa_musica_com_disco`: música × disco
  - `associa_musico_com_banda`: músico × banda
  - `associa_instrumento_com_estudio`: instrumento × estúdio

> Observação: os gatilhos leem campos de `NEW` que não existem nas tabelas às quais estão ligados (por exemplo, `NEW.codigo_instrumento` em `Musicos`), então as inserções nessas tabelas falham enquanto essas colunas ou tabelas de relacionamento não forem criadas.

### Parte 4: MongoDB (`part4trab.*.json`)

Exportações do banco `part4trab`, uma coleção por arquivo, cada uma com um documento de exemplo:

| Coleção | Exemplo |
|---------|---------|
| `bandas` | The Rockers |
| `musicos` | Carlos Silva, com endereço e telefone |
| `instrumentos` | Guitarra |
| `musicas` | Best Song (autores: Carlos Silva, Ana Lima) |
| `produtores` | João Mendes |
| `estudios` | Estúdio Central |

## Tecnologias

- PostgreSQL / PL/pgSQL
- MongoDB (JSON exportado no formato do MongoDB Compass, com `_id` em `$oid`)

## Estrutura

```
Trabalho Bandas/
├── trabPart3.txt                  # DDL, funções e gatilhos (PostgreSQL)
├── part4trab.bandas.json
├── part4trab.estudios.json
├── part4trab.instrumentos.json
├── part4trab.musicas.json
├── part4trab.musicos.json
└── part4trab.produtores.json
```

## Como executar

PostgreSQL:

```bash
psql -U postgres -d <banco> -f trabPart3.txt
```

MongoDB (os arquivos estão em formato de array JSON):

```bash
mongoimport --db part4trab --collection bandas --jsonArray --file part4trab.bandas.json
# repita para estudios, instrumentos, musicas, musicos e produtores
```

## Autores

- Arthur Bertoli
