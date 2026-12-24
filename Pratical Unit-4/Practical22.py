# Experiment 22: Weather Prediction

humidity = float(input("Enter humidity (%): "))
temperature = float(input("Enter temperature (C): "))

if humidity > 80 and temperature < 25:
    print("Weather: Rainy")

elif humidity > 60:
    print("Weather: Cloudy")

else:
    print("Weather: Sunny")

print("Humidity:", humidity)
print("Temperature:", temperature)