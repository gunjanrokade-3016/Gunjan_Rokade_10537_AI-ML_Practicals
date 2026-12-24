# Experiment 26: Data Scaling

from sklearn.preprocessing import MinMaxScaler, StandardScaler

data = [[10], [20], [30], [40], [50]]

minmax = MinMaxScaler()
standard = StandardScaler()

print("Original Data:")
print(data)

print("\nMin-Max Scaling:")
print(minmax.fit_transform(data))

print("\nStandardization:")
print(standard.fit_transform(data))