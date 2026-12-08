import pandas as pd

df = pd.read_csv('data/sales.csv')


print(df.head(10))

# Rows and Columns
print('**** Rows and Columns *****')
print(df.shape)


# Column Names
print('**** Column Names *****')
print(df.columns.tolist())


# Data types
print('**** Data types *****')
print(df.dtypes)



# Count NULL values
print('**** Count NULL values *****')
print(df.isna().sum())



# Count Duplicates
print('**** Count Duplicates *****')
print(df.duplicated().sum())



# Descriptive Statistics
print('**** Descriptive Statistics *****')
print(df.describe())



# Unique Regions
print('**** Unique Regions *****')
print(df['region'].unique())




# Unique Categories
print('**** Unique Categories *****')
print(df['product'].unique())