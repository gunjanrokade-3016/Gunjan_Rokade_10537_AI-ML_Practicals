# Experiment 16: Semantic Network and Forward Chaining

knowledge = {
    "Dog": {"is_a": "Animal"},
    "Animal": {"has": "Life"},
    "Cat": {"is_a": "Animal"}
}

facts = [("Dog", "is_a", "Animal"),
         ("Animal", "has", "Life")]

def forward_chaining():
    new_facts = True

    while new_facts:
        new_facts = False

        for a, relation, b in facts[:]:
            if relation == "is_a":
                for x, r, y in facts[:]:
                    if x == b and r == "has":
                        new_fact = (a, "has", y)

                        if new_fact not in facts:
                            facts.append(new_fact)
                            new_facts = True

    return facts

print("Inferred Facts:")
for fact in forward_chaining():
    print(fact)