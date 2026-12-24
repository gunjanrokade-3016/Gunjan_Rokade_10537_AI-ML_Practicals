# Experiment 13: Blocks World Problem

on = {
    "A": "B",
    "B": "C",
    "C": "table"
}

def clear(block):
    return block not in on.values()

def valid_stack(block1, block2):
    if block1 == block2:
        return False
    if clear(block1) and clear(block2):
        return True
    return False

print("Blocks World State:")
for block, position in on.items():
    print(block, "on", position)

print("\nIs A clear?", clear("A"))
print("Is C clear?", clear("C"))
print("Can A be stacked on D?", valid_stack("A", "D"))