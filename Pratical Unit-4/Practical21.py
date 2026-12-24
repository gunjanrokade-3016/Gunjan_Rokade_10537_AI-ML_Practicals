# Experiment 21: Uncertain Reasoning

rules = {
    "Rain": 0.90,
    "Cloudy": 0.70,
    "Windy": 0.40
}

print("Uncertain Reasoning Results")

for condition, confidence in rules.items():
    print(condition, "Confidence:", confidence)

best = max(rules, key=rules.get)

print("\nMost Likely Condition:", best)