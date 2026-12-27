import mysql.connector
import os

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Random123",
    database="CarRentalDB"
)

if connection.is_connected():
    print("Successfully connected to CarRentalDB!")