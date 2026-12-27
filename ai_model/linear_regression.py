import pandas as pd
import matplotlib.pyplot as plt
import numpy as np
from sklearn.linear_model import LinearRegression
from db_connection import connection

cursor = connection.cursor()

# Retrieve rental data
query = """
SELECT Rentals.RentalDays,
       Cars.DailyRate,
       Rentals.TotalAmount
FROM Rentals
INNER JOIN Cars
ON Rentals.CarID = Cars.CarID
"""

cursor.execute(query)
records = cursor.fetchall()
print("Records fetched:", records)

# Convert records into DataFrame
df = pd.DataFrame(
    records,
    columns=["RentalDays", "DailyRate", "TotalAmount"]
)

df = df.astype(float)


if df.empty:
    print("No rental records found. Please add rental records first.")
    exit()
else:
    print("Rental Dataset:")
    print(df)

    # Feature engineering
    df["RentalCost"] = df["RentalDays"] * df["DailyRate"]

    X = df[["RentalDays", "DailyRate", "RentalCost"]]
    y = df["TotalAmount"]

    # Train model
    model = LinearRegression()
    model.fit(X, y)

    print("\nModel trained successfully!")

    # User input
  # User input
car_id = int(input("Enter Car ID: "))

cursor = connection.cursor()

cursor.execute(
    "SELECT DailyRate FROM Cars WHERE CarID = %s",
    (car_id,)
)

car = cursor.fetchone()

if car:
    rate = float(car[0])
    print("Daily Rate: PKR", rate)

    days = int(input("Enter number of rental days: "))

    if days > 0 and rate > 0:

        new_data = pd.DataFrame({
            "RentalDays": [days],
            "DailyRate": [rate],
            "RentalCost": [days * rate]
        })

        prediction = model.predict(new_data)

        print("Estimated Revenue: PKR",
              round(prediction[0], 2))

        # Predict existing records
        predicted = model.predict(X)

        # Actual vs predicted graph
        plt.scatter(
            y, predicted,
            color="blue",
            label="Rental Records"
        )

        minimum = min(y.min(), predicted.min())
        maximum = max(y.max(), predicted.max())

        plt.plot(
            [minimum, maximum],
            [minimum, maximum],
            color="red",
            label="Perfect Prediction"
        )

        plt.xlabel("Actual Revenue (PKR)")
        plt.ylabel("Predicted Revenue (PKR)")
        plt.title("Car Rental Revenue Estimator")
        plt.legend()
        plt.grid(True)
        plt.show()

    else:
        print("Days and rate must be greater than zero.")

connection.close()