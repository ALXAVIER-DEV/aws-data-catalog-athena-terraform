# AWS Data Catalog com Terraform e Athena

Infraestrutura como código para criar e organizar um catálogo de dados na AWS com AWS Glue e AWS Athena.

## Visão geral

Este projeto provisiona recursos para catalogar dados e consultá-los por meio do AWS Athena. Os metadados podem ser mantidos no AWS Glue Data Catalog, enquanto os arquivos de dados ficam armazenados no Amazon S3.

## Recursos provisionados

- Bucket Amazon S3 para armazenar os dados e, opcionalmente, os resultados das consultas do Athena.
- Banco de dados e tabelas no AWS Glue Data Catalog.
- Workgroup do AWS Athena.
- Permissões e configurações necessárias para executar consultas.

> Os recursos criados dependem dos arquivos de configuração presentes neste repositório.

## Pré-requisitos

- Conta AWS
- AWS CLI configurada
- Terraform `>= 1.0`
- Permissões para criar recursos no S3, AWS Glue e Athena

## Como usar

1. Clone o repositório:

```bash
git clone <URL_DO_REPOSITORIO>
cd aws-data-catalog-athena-terraform
```

2. Configure as credenciais AWS:

```bash
aws configure
```

3. Inicialize o Terraform:

```bash
terraform init
```

4. Revise o plano:

```bash
terraform plan
```

5. Aplique a infraestrutura:

```bash
terraform apply
```

Para remover os recursos criados:

```bash
terraform destroy
```

## Variáveis

Consulte os arquivos `*.tfvars` e as declarações `variable` no diretório do projeto para visualizar e configurar os parâmetros disponíveis.

Exemplo:

```hcl
aws_region = "us-east-1"
project_name = "data-catalog"
```

## Estrutura esperada

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
└── README.md
```

## Consultas no Athena

Após a aplicação do Terraform:

1. Acesse o console do **Amazon Athena**.
2. Selecione o workgroup criado pelo projeto.
3. Selecione o banco de dados correspondente no Glue Data Catalog.
4. Execute consultas SQL sobre as tabelas catalogadas.

Exemplo:

```sql
SELECT *
FROM nome_da_tabela
LIMIT 10;
```

## Boas práticas

- Não versionar credenciais ou arquivos de estado.
- Usar variáveis para nomes de recursos e regiões.
- Aplicar criptografia e controle de acesso aos buckets S3.
- Revisar os custos associados ao armazenamento e às consultas no Athena.
- Verificar antes do `destroy`, pois os dados podem ser removidos permanentemente.

## Saída

O Terraform pode informar URLs, nomes de recursos, workgroups e configurações relevantes por meio de `outputs`. Consulte a saída depois de executar `terraform apply`.

## Licença

Adicione aqui a licença aplicável ao projeto.
