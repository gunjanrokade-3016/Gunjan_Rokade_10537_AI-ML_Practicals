# Experiment 28: Bias-Variance Tradeoff

from sklearn.tree import DecisionTreeClassifier
from sklearn.metrics import accuracy_score

X = [[1], [2], [3], [4], [5],
     [6], [7], [8], [9], [10]]

y = [0, 0, 0, 0, 1, 1, 1, 1, 1, 1]

for depth in [1, 2, 3, 5, 10]:

    model = DecisionTreeClassifier(max_depth=depth)
    model.fit(X, y)

    prediction = model.predict(X)
    accuracy = accuracy_score(y, prediction)

    print("Depth:", depth,
          "Accuracy:", accuracy)