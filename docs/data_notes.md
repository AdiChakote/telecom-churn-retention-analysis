# Data Notes

- Source: telecom customer churn dataset, 7,043 customers, 39 columns
- Customer Status: Stayed (4,720), Churned (1,869), Joined (454)
- Churn rate excludes new joiners:
  Churned / (Stayed + Churned) = 1,869 / 6,589 = 28.4%
- 120 customers have a negative Monthly Charge (data quality issue, handled in cleaning)
- Blank internet/add-on columns mean the customer has no internet service
- Blank Churn Category/Reason means the customer did not churn
- "None" in the Offer column means no offer was used
