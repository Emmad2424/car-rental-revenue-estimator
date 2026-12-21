import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="NewPassword123",
    database="CarRentalDB"
)

if connection.is_connected():
    print("Successfully connected to CarRentalDB!")

