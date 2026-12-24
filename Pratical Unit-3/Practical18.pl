# Experiment 18: Fault Diagnosis System

print("Car Fault Diagnosis System")

battery = input("Is battery working? (yes/no): ")
fuel = input("Is fuel available? (yes/no): ")
engine = input("Is engine starting? (yes/no): ")

if battery == "no":
    print("Diagnosis: Battery problem")

elif fuel == "no":
    print("Diagnosis: Fuel problem")

elif engine == "no":
    print("Diagnosis: Engine problem")

else:
    print("Diagnosis: No major fault detected")