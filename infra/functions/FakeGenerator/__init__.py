import logging
import azure.functions as func
from azure.storage.filedatalake import DataLakeServiceClient
from datetime import datetime
from faker import Faker
import json
import random
import os


def main(mytimer: func.TimerRequest) -> None:
    fake = Faker()
    data = []
    for _ in range(5):
        data.append({
            "id": fake.uuid4(),
            "nome": fake.name(),
            "email": fake.email(),
            "telefone": fake.phone_number(),
            "endereco": fake.address(),
            "idade": random.randint(18, 80),
            "criado_em": datetime.utcnow().isoformat()
        })

    # <- mesma SA da function
    account_name = os.environ["STORAGE_ACCOUNT_NAME"]
    account_key = os.environ["STORAGE_ACCOUNT_KEY"]
    file_system = os.environ["CONTAINER_RAW"]

    json_data = json.dumps(data, indent=2)
    file_name = f"{datetime.utcnow().strftime('%Y%m%d%H%M%S')}.json"

    service_client = DataLakeServiceClient(
        account_url=f"https://{account_name}.dfs.core.windows.net",
        credential=account_key
    )
    
    fs = service_client.get_file_system_client(file_system=file_system)
    file_client = fs.get_file_client(file_name)
    file_client.create_file()
    file_client.append_data(json_data, 0, len(json_data))
    file_client.flush_data(len(json_data))

    logging.info("✔ Dados fake enviados para o container raw!")
