LIST @retail_stage; 

COPY INTO customers
from @retail_stage
files=('customers.csv');

COPY INTO orders
from @retail_stage
files=('orders.csv');

COPY INTO products
from @retail_stage
files=('products.csv');
