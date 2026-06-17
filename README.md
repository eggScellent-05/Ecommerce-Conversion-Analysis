# E-Commerce Conversion & Churn Diagnostics

# Project Overview

-Analyzed 4.1 million e-commerce clickstream events using Python (Pandas) and SQL to map user journeys, calculate conversion rates, and find where the platform is losing money. Interactive funnel visualizations were built using Plotly to pinpoint the exact stages of revenue leakage.

# The Conversion Funnel Dashboard

![Interactive Funnel Dashboard](funnel_chart.png)

# Core Findings:

-Cart Abandonment Bottleneck: Found an 80.75% cart abandonment rate. While overall conversion is okay (6.63%), the checkout flow is heavily leaking revenue.

-Drop-offs Increase with Price: Segmenting the data showed that abandonment goes up as product cost increases, likely due to sticker shock at checkout:

-Budget Tier (< $5): 53.72% abandonment

-Mid-Range Tier ($5 - $15): 59.88% abandonment

-Premium Tier (> $15): 63.57% abandonment

-Revenue Recovery: Built a model showing we could potentially recover $208,421 in monthly revenue (approx. $2.5M annually) by making a few targeted UI changes to save high-intent carts.

# Recommendations:

-Adding a "Buy Now, Pay Later" option: Trigger a BNPL payment option specifically for premium items to reduce sticker shock at checkout.

-Dynamic Shipping UI: Add a progress bar in the cart ("Add $X more for free shipping") to encourage mid-range buyers to finish their purchase instead of leaving over flat-rate shipping fees.
