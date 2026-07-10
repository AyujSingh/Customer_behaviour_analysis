import pandas as pd

df=pd.read_csv("customer_shopping_behavior.csv")
print(df.head())

print(df.info())
print(df.duplicated().sum())
print(df.isna().sum())

df['Review Rating']=df.groupby('Category')['Review Rating'].transform(lambda x: x.fillna(x.median()))
print(df.isna().sum())
df.columns=df.columns.str.strip().str.lower().str.replace(" ","_").str.replace("/","_").str.replace("-","_").str.replace(".","_").str.replace("(","").str.replace(")","")
print(df.columns)


# Dividing the age into 4 quantiles and labeling them
labels=['Young Adults','Adults','Middle-aged','Seniors']
df['age_group']=pd.qcut(df['age'],q=4,labels=labels)
print(df['age_group'].value_counts())



# purchase frequency days

frequency_mapping = {
    'Fortnightly': 14,
    'Weekly': 7,
    'Monthly': 30,
    'Quarterly': 90,
    'Bi-Weekly': 14,
    'Annually': 365,
    'Every 3 Months': 90
}

df['purchase_frequency_days'] = df['frequency_of_purchases'].map(frequency_mapping)


print((df['discount_applied']== df['promo_code_used']).all())
df=df.drop(columns=['promo_code_used'],axis=1)
print(df.columns)

from sqlalchemy import create_engine
from urllib.parse import quote_plus

username = "root"
password = quote_plus("A")

host = "127.0.0.1"
port = "3306"
database = "mydatabase"

engine = create_engine(
    f"mysql+pymysql://{username}:{password}@{host}:{port}/{database}"
)

conn = engine.connect()

print("Connected Successfully")

df.to_sql("mytable", engine, if_exists="replace", index=False)

print("Data uploaded successfully")


