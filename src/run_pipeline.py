import sqlite3
import pandas as pd
import os

connection=sqlite3.connect("../data/shipment.db")
sql_folder="../sql"
report_path="../reports/Pharma_SLA_Report.xlsx"

sql_files=sorted(os.listdir(sql_folder))
with pd.ExcelWriter(report_path) as writer:
    for file in sql_files:
        with open(os.path.join(sql_folder,file),"r") as f:
            query=f.read()
        df=pd.read_sql_query(query,connection)
        sheet_name=file.split("_",1)[1].replace(".sql","")
        df.to_excel(
            writer,
            sheet_name=sheet_name,
            index=False
        )
        print(f"Generated sheet:{sheet_name}")
connection.close()

print("\nPipeline completed successfully!")
print("Report saved to reports/Pharma_SLA_Report.xlsx")