with open('dbdacsan.sql', 'a', encoding='utf-8') as f:
    f.write("\nSET FOREIGN_KEY_CHECKS = 1;\n")
print("Appended SET FOREIGN_KEY_CHECKS = 1; to dbdacsan.sql")
