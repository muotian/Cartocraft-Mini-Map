import os
import json

prefix = "white"
items = ["noodle"]

BASE_FILE = os.path.dirname(__file__)

for item in items:
    FILE_NAME = item.split("/")[-1]

    # Items
    PATH = "items/" + "/".join(item.split("/")[0:-1])
    PATH_DIRS = os.path.join(BASE_FILE, *PATH.split("/"))
    PATH_FILE = os.path.join(PATH_DIRS, f"{FILE_NAME}.json")
    os.makedirs(PATH_DIRS, exist_ok=True)

    data = {
        "model": {
            "type": "minecraft:model",
            "model": f"{prefix}:item/{item}"
        }
    }

    with open(PATH_FILE, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=4, ensure_ascii=False)

    # Models
    PATH = "models/item/" + "/".join(item.split("/")[0:-1])
    PATH_DIRS = os.path.join(BASE_FILE, *PATH.split("/"))
    PATH_FILE = os.path.join(PATH_DIRS, f"{FILE_NAME}.json")
    os.makedirs(PATH_DIRS, exist_ok=True)

    data = {
        "parent": "minecraft:item/generated",
        "textures": {
            "layer0": f"{prefix}:item/{item}"
        }
    }

    with open(PATH_FILE, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=4, ensure_ascii=False)