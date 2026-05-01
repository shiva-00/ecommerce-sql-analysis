# E-Commerce Sales Analysis using SQL

I've been working with data at my day job for almost 3 years, 
but always in Excel. This project was my first time doing 
serious analysis in SQL.

The dataset is from Olist, a real Brazilian e-commerce company. 
9 tables, 100,000+ orders, real transactions.

---

## What I was trying to find out

- How much did the business actually make?
- Which product categories drive the most revenue?
- Where are the customers coming from?
- Are customers happy? And does delivery speed affect that?
- How did the business grow over time?

---

## What I found

**The business grew fast — almost too fast**

Revenue went from $46K in October 2016 to over $1.1M per month 
by early 2018. That's impressive. But with that growth came 
problems — average delivery time of 12.5 days, and 11.5% of 
customers giving 1-star reviews. Those two numbers are connected.

**São Paulo runs the show**

SP state alone accounts for 42% of all orders and $6M in revenue. 
The next 9 states combined barely match it. That's a concentration 
risk most businesses wouldn't be comfortable with.

**Health & Beauty is the star category**

$1.44M in revenue, consistent demand. Watches & Gifts came second 
with fewer orders but higher average order value — meaning customers 
spend more per purchase on watches than on household items.

**Credit card dominates**

78% of revenue came through credit cards. Voucher users spent 4x 
less than credit card users on average — they're deal hunters, 
not high-value customers.

**November 2017 was something else**

Orders jumped from ~4,400 in October to 7,289 in November. 
Black Friday. Revenue crossed $1.15M in a single month for 
the first time. The running total shows the business crossed 
$6M cumulative revenue right at that point.

---

## The queries I wrote

| Query | What it answers |
|---|---|
| Order Status Distribution | How many orders delivered vs cancelled |
| Total Revenue KPIs | Overall revenue, orders, average order value |
| Revenue by Payment Type | How customers prefer to pay |
| Top 10 Categories by Revenue | Best performing product categories |
| Top 10 States by Orders | Geographic distribution of customers |
| Monthly Revenue Trend | How revenue grew month by month |
| Review Score Distribution | Customer satisfaction breakdown |
| Delivery Performance | Average, fastest, slowest delivery times |
| Running Total Revenue | Cumulative business growth over time |

---

## SQL concepts used

- JOINs across multiple tables (up to 3 at once)
- Aggregate functions — SUM, COUNT, AVG, MIN, MAX
- GROUP BY and ORDER BY
- DATE_FORMAT for time-based analysis
- DATEDIFF for delivery time calculation
- Window functions — SUM() OVER() for running totals
- Subqueries and filtering with WHERE

---

## How to run this yourself

**1. Get the dataset**

Download from Kaggle:
kaggle.com/datasets/olistbr/brazilian-ecommerce

**2. Set up MySQL**

You need MySQL 8.0+ installed. Create a database:
```sql
CREATE DATABASE olist_ecommerce;
```

**3. Import the data**

Update the password in `import_data.py` and run:

This loads all 9 tables automatically.

**4. Run the analysis**

Open `analysis_queries.sql` in MySQL Workbench or VS Code 
and run the queries.

---

## Key numbers to remember

- Total Revenue: $16,008,872
- Total Orders: 99,437
- Average Order Value: $154.11
- Top Category: Health & Beauty ($1.44M)
- Top State: São Paulo (42% of orders)
- Average Delivery Time: 12.5 days
- Customer Satisfaction: 77% gave 4-5 stars

---

## About me

I'm Shiva, a Data Analyst based in Bangalore with 2.9 years 
of experience. I built this project to move beyond Excel and 
get comfortable with SQL at scale.

📧 shivakumar1b2d@gmail.com  
🔗 Portfolio: https://shiva-00.github.io  
💼 GitHub: https://github.com/shiva-00
