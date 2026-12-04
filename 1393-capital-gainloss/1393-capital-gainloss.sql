# Write your MySQL query statement below
with new_table as(
    select stock_name, (case when operation = 'Sell' then price else -price end )as capital_gain_loss from Stocks
)

select stock_name, sum(capital_gain_loss)as capital_gain_loss from new_table
group by stock_name