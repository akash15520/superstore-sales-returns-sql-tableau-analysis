# Superstore Sales and Returns Analysis

**Goal:** find where Superstore is losing profit, and what it can do about it.

## Business problem
Superstore sells furniture, office supplies and technology. High sales do not always mean a healthy business, because a company can sell a lot and still make little money. I wanted to find the main causes of loss: which products, which discount levels, which places and which returns hurt profit, and how that can be improved.

## Data
Fictional sample (dummy) data, not from a real company, downloaded from internet sources and later increases number of rows with AI. It has two tables: `superstore` with about 10,000 order lines from 2018 to 2021, and `returns` with the returned orders and the reason for each return. The files are in the [Retail data](Retail%20data) folder.

## How I reached the answer
I went step by step. Each step is a numbered problem in [Business problems](Business%20problems) and the query and explanation are in [solutions.sql](solutions.sql) file and the output result are shared in [output-screenshots.pdf](output-screenshots.pdf) file.

**1. Understanding the data.** I started by checking the size of the data, the columns, the product categories and what the returns table holds, so I knew what I could answer.

**2. Is the business growing?** Yes. Sales dipped slightly in 2019 and then grew strongly, and profit grew every year. But in 2021, profit grew more slowly than sales, so the margin slipped a little. Growth was healthy, but it was not turning into profit as well as before.

**3. Which products lose money?** Tables, Bookcases and Supplies make a loss. Tables is the one to worry about, because it is one of the bigger sellers and still loses money. Chairs, Storage and Machines also sell well but keep very little of it as profit.

**4. Do discounts play a part?** The discount query helped us know how much to discount, which is helpful overall in keeping discounts balanced between sales and profit margin.

**5. Which places lose money?** Central and east regions is has negative profit margin and one of the highest negative margin.

**6. How much do returns add to the problem?** Returns are a small part of all orders, but one reason stands out: most orders are returned because the wrong item was sent. These orders also carry most of the profit tied up in returns, so this is the first thing to fix.

**7. Who are the customers?** Almost every customer ordered more than once, so the business has loyal customers. The top customers by profit are listed in the file.

## What the business can do
1. Review pricing, discounts and costs for Tables, Bookcases and Supplies.
2. Reduce wrong-item mistakes in picking and packing, since this is the main reason for returns.
3. Keep an eye on margin as sales grow.
4. A generally desirable discount is between 15 and 25 percent; going above this results in a loss, and below this leads to fewer orders and fewer sales

These are suggestions from the data. The data shows where money is lost, not always why.

## Assumptions
- Profit is taken as calculated after discount.
- A returned order is assumed to be fully refunded, so its profit counts as given up.
- A repeat customer is one with more than one order. Over four years this is an easy bar to meet.
- The returns table has no dates, so the timing of returns could not be studied.
## Dashboard
[![Superstore dashboard](superstore dashboard.png)]([YOUR-TABLEAU-LINK](https://public.tableau.com/app/profile/akash.yadav5762/viz/superstoresalesandreturnsanalysis/Dashboard1?publish=yes))

Click the picture to open the live dashboard on Tableau Public.

**What the dashboard shows**
- **Business at a Glance:** total sales, profit, margin and orders.
- **Yearly performance:** sales, profit and margin for each year, to see whether the business is growing.
- **Sub-category profit:** how much each product group sells and whether it makes or loses money.
- **Discount vs margin:** the profit margin at each discount level, to see where orders start losing money.
- **Profit by state:** which states make or lose money.
- **Why orders are returned:** the number of returned orders for each reason.
## Files
## Files
- [solutions.sql](solutions.sql): all queries with explanations and results
- [output-screenshots.pdf](output-screenshots.pdf): screenshots of the query results
- [Business problems](Business%20problems): the questions
- [Retail data](Retail%20data): raw data files

## Author
Akash Yadav | https://www.linkedin.com/in/akash155 | akash75520@gmail.com |
