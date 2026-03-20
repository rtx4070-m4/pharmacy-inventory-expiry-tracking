
CALL DeductInventory(1,1000,@s); SELECT @s;
CALL DeductInventory(1,10,@s); SELECT @s;
SELECT * FROM audit_logs;
