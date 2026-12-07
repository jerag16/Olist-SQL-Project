# Olist Late Deliveries: SQL Analysis

SQL queries for my case study on Olist, a Brazilian e-commerce marketplace, which tests how delivery delays affect customer review scores.

**[View the interactive dashboard on Tableau Public](https://public.tableau.com:9443/views/OlistLateDeliveries_17966064883430/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## Queries

- **01–04** validate the data (96,353 delivered orders with reviews, 2016–2018) and calculate days late for each order (actual delivery date − estimated date).
- **05–06** compare review scores across early, on-time and late orders, and measure late orders' share of all 1–2 star reviews.
- **07–08** check whether the effect holds across product categories and customer states.
- **09** calculates the bad-review rate for each day early or late.

## Result

Late orders were 6.7% of orders but 32.4% of 1–2 star reviews, and bad reviews jumped from 12% to 50% within 3 days of a missed date. Late deliveries concentrated in Rio de Janeiro and the Northeast, so I recommended recalibrating delivery estimates there and sending proactive delay alerts.
