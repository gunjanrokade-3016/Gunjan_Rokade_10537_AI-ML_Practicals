# Experiment 25: Naive Bayes Classifier

from sklearn.naive_bayes import GaussianNB

X = [
    [20, 80],
    [25, 85],
    [30, 90],
    [15, 40],
    [18, 45],
    [22, 50]
]

y = ["Pass", "Pass", "Pass",
     "Fail", "Fail", "Fail"]

model = GaussianNB()
model.fit(X, y)

result = model.predict([[24, 82]])

print("Predicted Result:", result[0])