# Experiment 15: Resolution and Unification

facts = [
    ("human", "socrates"),
    ("mortal_rule", "human")
]

def unify(x, y):
    return x == y

def prove_mortal(name):
    for fact in facts:
        if fact == ("human", name):
            return True
    return False

def resolution(name):
    if prove_mortal(name):
        print(name, "is human.")
        print("Therefore,", name, "is mortal.")
        return True
    return False

resolution("socrates")