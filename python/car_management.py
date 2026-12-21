from db_connection import connection

cursor = connection.cursor()

# Display available cars
cursor.execute("SELECT * FROM Cars WHERE Availability = 'Available'")
cars = cursor.fetchall()

for car in cars:
    print("Car ID:", car[0])
    print("Car Name:", car[1])
    print("Daily Rate: PKR", car[2])
    print("Availability:", car[3])
    print("----------------------")


# Display registered customers
cursor.execute("SELECT * FROM Customers")
customers = cursor.fetchall()

print("\n--- Registered Customers ---")

for customer in customers:
    print("Customer ID:", customer[0])
    print("Name:", customer[1])
    print("----------------------")


# Select a customer
customer_id = int(input("Enter Customer ID: "))

cursor.execute(
    "SELECT * FROM Customers WHERE CustomerID = %s",
    (customer_id,)
)

selected_customer = cursor.fetchone()


# Validate customer
if selected_customer:

    # Select a car
    car_id = int(input("Enter Car ID: "))

    cursor.execute(
        "SELECT * FROM Cars WHERE CarID = %s AND Availability = 'Available'",
        (car_id,)
    )

    selected_car = cursor.fetchone()

    if selected_car:

        daily_rate = selected_car[2]

        print("Selected Car:", selected_car[1])
        print("Daily Rate: PKR", daily_rate)

        rental_days = int(input("Enter rental days: "))

        if rental_days <= 0:
            print("Rental days must be greater than 0.")

        else:
            total_amount = daily_rate * rental_days

            print("Rental Days:", rental_days)
            print("Total Amount: PKR", total_amount)

            # Save rental
            cursor.execute(
                "INSERT INTO Rentals (CustomerID, CarID, RentalDays, TotalAmount) VALUES (%s, %s, %s, %s)",
                (customer_id, car_id, rental_days, total_amount)
            )

            connection.commit()
            print("Rental saved successfully!")

            # Update car availability
            cursor.execute(
                "UPDATE Cars SET Availability = 'Rented' WHERE CarID = %s",
                (car_id,)
            )

            connection.commit()
            print("Car availability updated successfully!")

    else:
        print("Car not available or invalid Car ID.")

else:
    print("Invalid Customer ID!")


# Display rental history
cursor.execute("""
    SELECT Customers.CustomerName, Cars.CarName,
           Rentals.RentalDays, Rentals.TotalAmount
    FROM Rentals
    INNER JOIN Customers
    ON Rentals.CustomerID = Customers.CustomerID
    INNER JOIN Cars
    ON Rentals.CarID = Cars.CarID
""")
rentals = cursor.fetchall()
print("\n--- Rental History ---")
for rental in rentals:
    print("Customer:", rental[0])
    print("Car:", rental[1])
    print("Rental Days:", rental[2])
    print("Total Amount: PKR", rental[3])
    print("----------------------")


cursor.close()
connection.close()
