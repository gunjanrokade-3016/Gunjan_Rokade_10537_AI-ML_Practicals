# Experiment 27: Student Exam Prediction

attendance = float(input("Enter attendance (%): "))
marks = float(input("Enter internal marks: "))

if attendance >= 75 and marks >= 40:
    print("Prediction: Pass")

elif attendance >= 75 and marks < 40:
    print("Prediction: Needs Improvement")

else:
    print("Prediction: At Risk")