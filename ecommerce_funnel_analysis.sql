/* =============================================================================
Project: User Conversion Funnel & Drop-off Analysis
Objective: Identifying UI/UX friction points in the user checkout journey.
=============================================================================
*/

WITH funnel_stages AS (
    -- Extracting unique user counts for each stage of the buying process
    SELECT 
        COUNT(DISTINCT CASE WHEN event_type = 'view' THEN user_id END) AS product_views,
        COUNT(DISTINCT CASE WHEN event_type = 'cart' THEN user_id END) AS added_to_cart,
        COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS successful_purchases
    FROM 
        ecommerce_events_history
    WHERE 
        event_time >= '2019-10-01' -- Filter for the October dataset
)

-- Calculating stage-to-stage conversion rates and drop-offs
SELECT 
    product_views,
    added_to_cart,
    successful_purchases,
    ROUND((added_to_cart * 100.0) / NULLIF(product_views, 0), 2) AS view_to_cart_conversion_pct,
    ROUND((successful_purchases * 100.0) / NULLIF(added_to_cart, 0), 2) AS cart_to_purchase_conversion_pct,
    ROUND((successful_purchases * 100.0) / NULLIF(product_views, 0), 2) AS overall_conversion_rate_pct
FROM 
    funnel_stages;