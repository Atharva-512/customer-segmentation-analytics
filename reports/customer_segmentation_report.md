# Customer Segmentation Report

## Objective
Segment customers based on purchasing behavior to support targeted marketing strategies.

## Methodology
- Engineered RFM-style features: purchase frequency, monetary value, average order value.
- Standardized features and applied K-Means clustering.
- Used the elbow method to select k = 4 clusters.

## Segments Identified
| Segment | Description | Characteristics |
|---|---|---|
| High Value | Top spenders | High monetary value, moderate frequency |
| Frequent Shoppers | Regular buyers | High frequency, moderate spend |
| Low Engagement | Occasional buyers | Low frequency and spend |
| At Risk | Declining activity | Low recent activity, historically active |

## Key Insights
- High Value customers contribute a disproportionate share of total revenue and should receive loyalty incentives.
- Frequent Shoppers respond well to volume-based promotions.
- At Risk customers represent a re-engagement opportunity via targeted campaigns.

## Recommendations
- Launch retention campaigns for At Risk segment.
- Offer premium loyalty perks for High Value customers.
- Use cross-sell promotions for Frequent Shoppers to increase average order value.
