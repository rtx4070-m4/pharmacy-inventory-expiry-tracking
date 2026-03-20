
from services.inventory_service import *

def main():
    while True:
        print("\n1.View Inventory 2.Deduct 3.Alerts 4.Exit")
        c = input("Choice: ")
        if c=="1": view_inventory()
        elif c=="2":
            deduct_inventory(int(input("Batch: ")), int(input("Qty: ")))
        elif c=="3": show_alerts()
        elif c=="4": break

if __name__ == "__main__":
    main()
