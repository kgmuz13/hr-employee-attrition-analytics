"""HR attrition EDA.
Dataset: Kaggle IBM HR Analytics Attrition
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
Place the CSV at data/hr_attrition.csv and run:
    python python/hr_attrition_analysis.py
"""
import pandas as pd

DATA_PATH = "data/hr_attrition.csv"


def attrition_rate(df, column):
    return (
        df.assign(left=(df["Attrition"] == "Yes").astype(int))
        .groupby(column)["left"]
        .agg(employees="count", attrition_rate_pct=lambda s: round(100 * s.mean(), 2))
        .sort_values("attrition_rate_pct", ascending=False)
    )


def main():
    df = pd.read_csv(DATA_PATH)
    print(f"Rows: {len(df)}  Columns: {len(df.columns)}")
    left = (df["Attrition"] == "Yes").sum()
    print(f"Overall attrition rate: {100 * left / len(df):.2f}%")
    for column in ["Department", "JobRole", "OverTime", "MaritalStatus", "JobSatisfaction"]:
        print(f"\nAttrition by {column}")
        print(attrition_rate(df, column))
    print("\nLeft vs stayed profile")
    print(df.groupby("Attrition")[["Age", "MonthlyIncome", "YearsAtCompany"]].mean().round(2))


if __name__ == "__main__":
    main()
