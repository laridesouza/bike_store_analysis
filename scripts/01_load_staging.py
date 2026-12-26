

import os
import pandas as pd
import pyodbc

from pathlib import Path
from dotenv import load_dotenv


# =====================================================
# 1. CONFIGURAÇÕES DO PROJETO
# =====================================================

PROJECT_DIR = Path(__file__).resolve().parents[1]

DATA_DIR = PROJECT_DIR / "data"
PROCESSED_DIR = DATA_DIR / "processed"


# =====================================================
# 2. CARREGAR VARIÁVEIS DO .ENV
# =====================================================

load_dotenv(PROJECT_DIR / ".env")

SERVER = os.getenv("DB_SERVER")
DATABASE = os.getenv("DB_NAME")
DRIVER = os.getenv("DB_DRIVER")
TRUSTED_CONNECTION = os.getenv("DB_TRUSTED_CONNECTION")
ENCRYPT = os.getenv("DB_ENCRYPT", "yes")
TRUST_SERVER_CERTIFICATE = os.getenv(
    "DB_TRUST_SERVER_CERTIFICATE", "yes"
)

required_settings = {
    "DB_SERVER": SERVER,
    "DB_NAME": DATABASE,
    "DB_DRIVER": DRIVER,
    "DB_TRUSTED_CONNECTION": TRUSTED_CONNECTION
}

missing_settings = [
    key for key, value in required_settings.items()
    if not value
]

if missing_settings:
    raise ValueError(
        f"Configurações ausentes no .env: {missing_settings}"
    )


# =====================================================
# 3. STRING DE CONEXÃO
# =====================================================

CONNECTION_STRING = (
    f"DRIVER={{{DRIVER}}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    f"Trusted_Connection={TRUSTED_CONNECTION};"
    f"Encrypt={ENCRYPT};"
    f"TrustServerCertificate={TRUST_SERVER_CERTIFICATE};"
)


# =====================================================
# 4. ESTRUTURA DAS TABELAS
# =====================================================

TABLES = {
    "brands": [
        "brand_id", "brand_name"
    ],
    "categories": [
        "category_id", "category_name"
    ],
    "customers": [
        "customer_id", "first_name", "last_name",
        "phone", "email", "street", "city",
        "state", "zip_code"
    ],
    "order_items": [
        "order_id", "item_id", "product_id",
        "quantity", "list_price", "discount"
    ],
    "orders": [
        "order_id", "customer_id", "order_status",
        "order_date", "required_date", "shipped_date",
        "store_id", "staff_id"
    ],
    "products": [
        "product_id", "product_name", "brand_id",
        "category_id", "model_year", "list_price"
    ],
    "staffs": [
        "staff_id", "first_name", "last_name",
        "email", "phone", "active", "store_id",
        "manager_id"
    ],
    "stocks": [
        "store_id", "product_id", "quantity"
    ],
    "stores": [
        "store_id", "store_name", "phone", "email",
        "street", "city", "state", "zip_code"
    ]
}


# =====================================================
# 5. CONECTAR AO SQL SERVER
# =====================================================

connection = None
cursor = None

try:

    print("=" * 55)
    print("INICIANDO IMPORTAÇÃO PARA STAGING")
    print("=" * 55)

    connection = pyodbc.connect(CONNECTION_STRING)
    cursor = connection.cursor()

    print("\nConexão estabelecida com sucesso!")

    # Confirmar banco e servidor utilizados

    cursor.execute("""
        SELECT
            DB_NAME() AS database_name,
            @@SERVERNAME AS server_name;
    """)

    result = cursor.fetchone()

    print(f"Banco conectado: {result[0]}")
    print(f"Servidor conectado: {result[1]}")


    # =================================================
    # 6. IMPORTAR OS ARQUIVOS PARA STAGING
    # =================================================

    cursor.fast_executemany = True

    for table_name, columns in TABLES.items():

        processed_file = PROCESSED_DIR / f"{table_name}.csv"
        original_file = DATA_DIR / f"{table_name}.csv"

        # Priorizar CSV processado, quando disponível

        if processed_file.exists():
            file_path = processed_file
        else:
            file_path = original_file

        if not file_path.exists():
            raise FileNotFoundError(
                f"Arquivo não encontrado: {file_path}"
            )

        print(f"\n{'-' * 45}")
        print(f"Processando tabela: {table_name}")
        print(f"Arquivo: {file_path.name}")

        # Ler CSV

        df = pd.read_csv(
            file_path,
            dtype="string",
            keep_default_na=False
        )

        # Validar colunas

        if list(df.columns) != columns:
            raise ValueError(
                f"Colunas inesperadas em {table_name}.\n"
                f"Esperadas: {columns}\n"
                f"Encontradas: {list(df.columns)}"
            )

        print(f"Registros encontrados no CSV: {len(df)}")

        # Criar tabela staging caso não exista

        column_definitions = ", ".join(
            f"[{column}] NVARCHAR(MAX) NULL"
            for column in columns
        )

        create_sql = f"""
        IF OBJECT_ID('staging.{table_name}', 'U') IS NULL
        BEGIN
            CREATE TABLE staging.{table_name} (
                {column_definitions}
            );
        END;
        """

        print(f"Criando/verificando staging.{table_name}...")

        cursor.execute(create_sql)
        connection.commit()

        print("Tabela criada ou já existente.")

        # Limpar registros anteriores

        cursor.execute(
            f"TRUNCATE TABLE staging.{table_name};"
        )

        # Preparar INSERT

        column_names = ", ".join(
            f"[{column}]" for column in columns
        )

        placeholders = ", ".join(
            "?" for _ in columns
        )

        insert_sql = f"""
        INSERT INTO staging.{table_name}
        ({column_names})
        VALUES ({placeholders});
        """

        # Converter células vazias em NULL

        rows = [
            tuple(
                None if value == "" else str(value)
                for value in row
            )
            for row in df.itertuples(index=False, name=None)
        ]

        # Inserir em lotes

        batch_size = 1000

        for start in range(0, len(rows), batch_size):

            batch = rows[start:start + batch_size]

            cursor.executemany(insert_sql, batch)

        connection.commit()

        print(
            f"SUCESSO: {table_name} - "
            f"{len(df)} registros importados."
        )


    # =================================================
    # 7. VALIDAÇÃO DA IMPORTAÇÃO
    # =================================================

    print("\n" + "=" * 55)
    print("VALIDANDO REGISTROS NO SQL SERVER")
    print("=" * 55)

    total_records = 0

    for table_name in TABLES:

        cursor.execute(
            f"SELECT COUNT(*) FROM staging.{table_name};"
        )

        count = cursor.fetchone()[0]

        total_records += count

        print(f"{table_name}: {count} registros")

    print("-" * 55)
    print(f"TOTAL IMPORTADO: {total_records} registros")

    print("\nIMPORTAÇÃO FINALIZADA COM SUCESSO!")


except Exception as error:

    if connection:
        connection.rollback()

    print("\n" + "=" * 55)
    print("ERRO DURANTE A IMPORTAÇÃO")
    print("=" * 55)

    print(type(error).__name__)
    print(error)

    raise


finally:

    if cursor:
        cursor.close()

    if connection:
        connection.close()

    print("\nConexão encerrada.")
