import re
from pathlib import Path

path = Path(r"c:\Users\josed\OneDrive\Escritorio\DV2\juego-phaser3.html")
text = path.read_text(encoding="utf-8")

text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
text = re.sub(r"//.*", "", text)
text = re.sub(r"\n{3,}", "\n\n", text)

path.write_text(text, encoding="utf-8")
print("Comentarios eliminados.")