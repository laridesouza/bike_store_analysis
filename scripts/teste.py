from pathlib import Path

print("Diretório atual:")
print(Path.cwd())

print("\nArquivos na pasta atual:")
for item in Path.cwd().iterdir():
    print(item.name)