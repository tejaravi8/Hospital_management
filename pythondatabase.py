# # import mysql.connector
# # db=mysql.connector.connect(
# #     host='localhost',
# #     user='root',
# #     password='Raviteja_41863',
# #     database='hospital_management'
# # )

# # cursor = db.cursor()

# # cursor.execute("select * from doctors")
# # data=cursor.fetchall()
# # print(data)
# import csv
# import mysql.connector

# db=mysql.connector.connect(
#     host="localhost",
#     user="root",
#     password="Raviteja_41863",
#     database="Hospital_management"
# )
# print(db.is_connected())

# cursor=db.cursor()


# # tables=["doctors","patients","treatments","hospitals","departments"]
# # for i in tables:
# #     cursor.execute(f"select * from {i}")
# #     data=cursor.fetchall()
# # # print(data)
# #     columns=[c[0] for c in cursor.description]
# # # print(cursor.description)
# # # print(columns)

# #     with open(f"{i}.csv", "w",newline='',encoding='utf-8') as file:
# #         writer = csv.writer(file)
# #         writer.writerow(columns)
# #         writer.writerows(data)

# # print("Data Converted Successfully")
# # db.close()
# # print(db.is_connected())
    

# cursor=db.cursor()
# cursor.execute('SELECT * FROM DOCTORS')
# d=cursor.fetchall()
# raw=cursor.description
# with open("doctor.csv","w",newline='') as file:

# # fetchmany for get specific number of data

import csv
import mysql.connector

db_connection=mysql.connector.connect(
    host='localhost',
    user='root',
    password='Raviteja_41863',
    database="hospital_management"
)

cursor=db_connection.cursor()

cursor.execute("show tables")
tables=cursor.fetchall()
tables=[i[0] for i in tables]
print(tables)

for table in tables:
    cursor.execute(f"select * from {table}")
    data=cursor.fetchall()

    coloum_names=[i[0] for i in cursor.description]

    with open(f'{table}.csv','w',newline='',encoding='utf-8') as file:
        writer=csv.writer(file)
        writer.writerow(coloum_names)
        writer.writerows(data)
        
print("success")