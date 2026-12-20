import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from pathlib import Path
chart_dir = Path(__file__).resolve().parent.parent / "Charts" / "EDA_Charts"
chart_dir.mkdir(parents=True, exist_ok=True)

print("Chart folder is ready!")
# Load dataset
file_path = r"C:\Users\HP\Downloads\Projects (excel)\Projects (excel)\CLEANED CUSTOMER CHURN.xlsx"

df = pd.read_excel(file_path)

# Display first 5 rows
print("FIRST 5 ROWS")
print(df.head())

# Dataset shape
print("\nDATASET SHAPE")
print(df.shape)

# Column names
print("\nCOLUMN NAMES")
print(df.columns.tolist())
# Dataset Information
print("\nDATASET INFORMATION")
df.info()

# Statistical Summary
print("\nSTATISTICAL SUMMARY")
print(df.describe())

# Missing Values
print("\nMISSING VALUES")
print(df.isnull().sum())

# Duplicate Records
print("\nDUPLICATE RECORDS")
print(df.duplicated().sum())
# Customer Churn Distribution


churn_count = df['Churn'].value_counts()

print("\nCUSTOMER CHURN COUNT")
print(churn_count)

plt.figure(figsize=(7, 5))

sns.countplot(data=df, x='Churn')

plt.title('Customer Churn Distribution')
plt.xlabel('Churn Status')
plt.ylabel('Number of Customers')

# Save chart
plt.savefig(
    chart_dir / "Churn_Distribution.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

churn_rate = df['Churn'].value_counts(normalize=True) * 100
print("\nCHURN RATE")
print(churn_rate.round(2))
## Churn by Gender
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x='gender', hue='Churn')
plt.title('Churn by Gender')
plt.xlabel('Gender')
plt.ylabel('Number of Customers')
plt.savefig(
    chart_dir / "Churn_by_Gender.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close()
##3. Churn by Contract
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='Contract', hue='Churn')
plt.title('Churn by Contract Type')
plt.xticks(rotation=15)
plt.savefig(
    chart_dir /"Churn by Contract Type.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##4. Churn by Internet Service
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='InternetService', hue='Churn')
plt.title('Churn by Internet Service')
plt.savefig(
    chart_dir / "Churn by Internet Service.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##5. Churn by Payment Method
plt.figure(figsize=(9, 5))
sns.countplot(data=df, x='PaymentMethod', hue='Churn')
plt.title('Churn by Payment Method')
plt.xticks(rotation=20)
plt.savefig(
    chart_dir / "Churn by Payment Method.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##6. Customer Tenure Distribution
plt.figure(figsize=(8, 5))
sns.histplot(data=df, x='tenure', hue='Churn', bins=20, kde=True)
plt.title('Customer Tenure Distribution')
plt.xlabel('Tenure (Months)')
plt.savefig(
    chart_dir / "Customer Tenure Distribution.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##Churn by Senior Citizen
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x='SeniorCitizen', hue='Churn')
plt.title('Churn by Senior Citizen')
plt.xlabel('Senior Citizen (0 = No, 1 = Yes)')
plt.savefig(
    chart_dir / "Chrun by Senior Citizen.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##Churn by Tech Support
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='TechSupport', hue='Churn')
plt.title('Churn by Tech Support')
plt.savefig(
    chart_dir /"Churn by Tech Support.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##Churn by Online Security
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='OnlineSecurity', hue='Churn')
plt.title('Churn by Online Security')
plt.savefig(
    chart_dir / "Chrun by Online Security.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
##Churn by Online Backup
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='OnlineBackup', hue='Churn')
plt.title('Churn by Online Backup')
plt.savefig(
    chart_dir / "Churn by Online Backup.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
#Churn by Device Protection
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x='DeviceProtection', hue='Churn')
plt.title('Churn by Device Protection')
plt.savefig(
    chart_dir / "Churn by Device Protection.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()
# Churn by Monthly Charges
plt.figure(figsize=(8, 5))
sns.boxplot(data=df, x='Churn', y='MonthlyCharges')
plt.title('Monthly Charges by Churn Status')
plt.xlabel('Churn Status')
plt.ylabel('Monthly Charges')
plt.savefig(
    chart_dir / "Monthly_Charges.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close()
# Churn by Dependents
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x='Dependents', hue='Churn')
plt.title('Churn by Dependents')
plt.xlabel('Dependents')
plt.ylabel('Number of Customers')

plt.savefig(
    chart_dir / "Churn_by_Dependents.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close()
# Multivariate Analysis
# Contract + Internet Service + Churn

# MULTIVARIATE ANALYSIS

# 1. Contract + Internet Service + Churn
g = sns.catplot(
    data=df,
    x='Contract',
    hue='Churn',
    col='InternetService',
    kind='count',
    height=5,
    aspect=1
)

g.fig.suptitle(
    'Customer Churn by Contract and Internet Service',
    y=1.05
)

g.savefig(
    chart_dir / "Contract_Internet_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)


# 2. Contract + Payment Method + Churn
g = sns.catplot(
    data=df,
    x='PaymentMethod',
    hue='Churn',
    col='Contract',
    kind='count',
    height=5,
    aspect=1
)

g.fig.suptitle(
    'Churn by Contract and Payment Method',
    y=1.05
)

g.savefig(
    chart_dir / "Contract_Payment_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)


# 3. Tenure Group + Contract + Churn
df['TenureGroup'] = pd.cut(
    df['tenure'],
    bins=[-1, 12, 24, 48, 72],
    labels=['0-12', '13-24', '25-48', '49-72']
)

g = sns.catplot(
    data=df,
    x='TenureGroup',
    hue='Churn',
    col='Contract',
    kind='count',
    height=5,
    aspect=1
)

g.fig.suptitle(
    'Churn by Tenure Group and Contract',
    y=1.05
)

g.savefig(
    chart_dir / "Tenure_Contract_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)


# 4. Senior Citizen + Contract + Churn
g = sns.catplot(
    data=df,
    x='Contract',
    hue='Churn',
    col='SeniorCitizen',
    kind='count',
    height=5,
    aspect=1
)

g.fig.suptitle(
    'Churn by Senior Citizen and Contract',
    y=1.05
)

g.savefig(
    chart_dir / "Senior_Contract_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)


# 5. Internet Service + Monthly Charges + Churn
g = sns.catplot(
    data=df,
    x='InternetService',
    y='MonthlyCharges',
    hue='Churn',
    kind='box',
    height=5,
    aspect=1.3
)

g.fig.suptitle(
    'Monthly Charges by Internet Service and Churn',
    y=1.05
)

g.savefig(
    chart_dir / "Internet_MonthlyCharges_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)


# 6. Tech Support + Contract + Churn
g = sns.catplot(
    data=df,
    x='TechSupport',
    hue='Churn',
    col='Contract',
    kind='count',
    height=5,
    aspect=1
)

g.fig.suptitle(
    'Churn by Tech Support and Contract',
    y=1.05
)

g.savefig(
    chart_dir / "TechSupport_Contract_Churn.png",
    dpi=300,
    bbox_inches="tight"
)
plt.show()
plt.close(g.fig)

# # KEY BUSINESS METRICS

total_customers = len(df)

churned_customers = (df['Churn'] == 'Yes').sum()

retained_customers = (df['Churn'] == 'No').sum()

churn_rate = (churned_customers / total_customers) * 100

retention_rate = (retained_customers / total_customers) * 100

average_tenure = df['tenure'].mean()

average_monthly_charges = df['MonthlyCharges'].mean()

print("\n========== BUSINESS METRICS ==========")

print("Total Customers:", total_customers)
print("Churned Customers:", churned_customers)
print("Retained Customers:", retained_customers)
print("Churn Rate:", round(churn_rate, 2), "%")
print("Retention Rate:", round(retention_rate, 2), "%")
print("Average Tenure:", round(average_tenure, 2), "months")
print("Average Monthly Charges:", round(average_monthly_charges, 2))
# BUSINESS INSIGHTS

print("\n========== BUSINESS INSIGHTS ==========")

print("\n1. Overall Churn:")
print("The overall customer churn rate is 26.54%.")

print("\n2. Contract Analysis:")
print("Month-to-month customers have a higher churn rate.")

print("\n3. Tenure Analysis:")
print("Customers with shorter tenure are more likely to churn.")

print("\n4. Internet Service Analysis:")
print("Fiber optic customers show a higher churn rate.")

print("\n5. Payment Method Analysis:")
print("Customers using electronic checks show a higher churn rate.")

print("\n6. Senior Citizen Analysis:")
print("Senior citizens have a higher churn rate than non-senior customers.")

# BUSINESS RECOMMENDATIONS

print("\n========== BUSINESS RECOMMENDATIONS ==========")

print("\n1. Improve onboarding for new customers.")
print("2. Introduce loyalty benefits for month-to-month customers.")
print("3. Investigate service quality and pricing for fiber optic customers.")
print("4. Review the electronic check payment experience.")
print("5. Provide suitable support options for senior customers.")
chart_dir = Path(__file__).resolve().parent.parent / "Charts" / "EDA_Charts"
chart_dir.mkdir(parents=True, exist_ok=True)

print("Chart folder is ready!")
print(chart_dir)