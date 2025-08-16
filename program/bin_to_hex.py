import os.path
import sys

filename = sys.argv[1] if len(sys.argv) > 1 else "program.bin"
if not os.path.isfile(filename):
    print(f"File not found: {filename}")
    sys.exit(1)

if not filename.endswith(".bin"):
    print(f"Expected a .bin file, got: {filename}")
    sys.exit(1)

with open(filename, "rb") as f:
    data = f.read()

with open(filename.replace(".bin", ".hex"), "w") as f:
    for i in range(0, len(data), 4):
        word = data[i:i+4]
        # pad if needed
        word += b'\x00' * (4 - len(word))
        # reverse for little-endian
        f.write(f"{word[::-1].hex()}\n")
