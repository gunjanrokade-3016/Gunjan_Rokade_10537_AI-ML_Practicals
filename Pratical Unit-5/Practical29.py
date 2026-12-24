# Experiment 29: Confusion Matrix

from sklearn.metrics import confusion_matrix, accuracy_score

actual = [1, 0, 1, 1, 0, 0, 1, 0]
predicted = [1, 0, 1, 0, 0, 1, 1, 0]

cm = confusion_matrix(actual, predicted)

tn, fp, fn, tp = cm.ravel()

accuracy = accuracy_score(actual, predicted)

print("Confusion Matrix:")
print(cm)

print("True Positive:", tp)
print("True Negative:", tn)
print("False Positive:", fp)
print("False Negative:", fn)

print("Accuracy:", accuracy * 100, "%")