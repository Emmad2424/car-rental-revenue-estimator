import utils.http_session
import utils.transport
import utils.session
import mysql.connector
import os

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Random123",
    database="CarRentalDB"
)
print("Connected Database:", connection.database)
if connection.is_connected():
    print("Successfully connected to CarRentalDB!")