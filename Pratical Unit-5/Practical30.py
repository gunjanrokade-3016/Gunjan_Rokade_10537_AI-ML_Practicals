# Experiment 30: Loan Approval System

from sklearn.metrics import precision_score, recall_score, f1_score

actual = [1, 1, 0, 1, 0, 0]
predicted = [1, 1, 0, 0, 0, 1]

income = float(input("Enter monthly income: "))
credit_score = int(input("Enter credit score: "))

if income >= 25000 and credit_score >= 650:
    print("Loan Approved")
else:
    print("Loan Rejected")

precision = precision_score(actual, predicted)
recall = recall_score(actual, predicted)
f1 = f1_score(actual, predicted)

print("\nModel Evaluation")
print("Precision:", precision)
print("Recall:", recall)
print("F1 Score:", f1)