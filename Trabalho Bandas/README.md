# Trabalho Bandas

> Projeto da disciplina **Banco de Dados II** — Ciência da Computação, UDESC.

## Sobre

Banco de dados sobre bandas musicais: músicos, instrumentos, discos, músicas, produtores e estúdios. O trabalho tem duas partes: um esquema relacional em PostgreSQL com funções e gatilhos em PL/pgSQL (parte 3) e a exportação dos dados para coleções do MongoDB (parte 4).

## Conteúdo

### Parte 3: PostgreSQL (`trabPart3.txt`)

- **Tabelas das entidades:** `Musicos`, `Bandas`, `Instrumentos`, `Discos`, `Musicas`, `Produtores` e `Estudios`.
- **Tabelas de relacionamento (N:N):** `Musico_Toca_Instrumento`, `Produtor_Produz_Disco`, `Banda_Tem_Disco`, `Disco_Contem_Musica`, `Musico_Integra_Banda` e `Estudio_Tem_Instrumento`, todas com chaves estrangeiras para as entidades.
- **Funções de gatilho** (`RETURNS TRIGGER`, executadas `BEFORE INSERT` nas tabelas de relacionamento). Cada uma verifica se os registros relacionados existem, lança `RAISE EXCEPTION` se não existirem e emite um `RAISE NOTICE` confirmando a associação:
  - `insere_musico_toca_instrumento` em `Musico_Toca_Instrumento`: músico × instrumento
  - `associa_disco_produtor` em `Produtor_Produz_Disco`: disco × produtor
  - `associa_musica_com_disco` em `Disco_Contem_Musica`: música × disco
  - `associa_musico_com_banda` em `Musico_Integra_Banda`: músico × banda
  - `associa_instrumento_com_estudio` em `Estudio_Tem_Instrumento`: instrumento × estúdio
- **Dados de exemplo:** os mesmos registros exportados para o MongoDB na parte 4, mais um disco e as associações entre eles.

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
├── trabPart3.txt                  # DDL, funções, gatilhos e dados de exemplo (PostgreSQL)
├── part4trab.bandas.json
├── part4trab.estudios.json
├── part4trab.instrumentos.json
├── part4trab.musicas.json
├── part4trab.musicos.json
└── part4trab.produtores.json
```

## Como executar

PostgreSQL (versão 11 ou superior, por causa de `EXECUTE FUNCTION` nos gatilhos), em um banco vazio:

```bash
createdb -U postgres bandas
psql -U postgres -d bandas -f trabPart3.txt
```

O script cria as tabelas, as funções, os gatilhos e insere os dados de exemplo. Para ver um gatilho rejeitando uma associação inválida:

```sql
INSERT INTO Musico_Toca_Instrumento (nro_registro, codigo_instrumento) VALUES (1, 99);
-- ERRO: Instrumento com código 99 não existe
```

MongoDB (os arquivos estão em formato de array JSON):

```bash
mongoimport --db part4trab --collection bandas --jsonArray --file part4trab.bandas.json
# repita para estudios, instrumentos, musicas, musicos e produtores
```

## Autores

- Arthur Bertoli
