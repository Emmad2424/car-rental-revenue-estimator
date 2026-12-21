from db_connection import connection

cursor = connection.cursor()

cursor.execute("SELECT * FROM Cars WHERE Availability = 'Available'")

cars = cursor.fetchall()

for car in cars:
    print(car)