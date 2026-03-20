
from db import get_connection

def view_inventory():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
    SELECT m.name, b.id, b.batch_number, b.quantity, b.expiry_date
    FROM batches b
    JOIN medications m ON m.id = b.medication_id
    """)
    for row in cursor.fetchall():
        print(row)
    conn.close()

def deduct_inventory(batch_id, qty):
    conn = get_connection()
    cursor = conn.cursor()
    result = cursor.callproc('DeductInventory', [batch_id, qty, 0])
    print("Success" if result[2] else "Failed")
    conn.close()

def show_alerts():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM expiry_alerts")
    for row in cursor.fetchall():
        print(row)
    conn.close()
