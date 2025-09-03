use onlineclothingstore;

-- 1, vilka kunder har köpt svarta byxor i strl M av märket sweetpants, lista namn
select customer.firstname as CustomerName, item.name as itemName from customer 
inner join shoppingCart on customer.id = shoppingCart.customerid
inner join orderItems on shoppingCart.id = orderItems.shoppingCartId
inner join item on orderItems.itemId = item.id
where item.name = 'trousers' and item.size = 'M' and color = 'black' and brand = 'sweetpants';

-- 2 Skapa en kundlista med den totala summan pengar som varje kund har handlat för.
select customer.firstName as FirstName, customer.lastName as Surname, sum(orderItems.quantity * item.price) as totalSpent 
from customer inner join shoppingCart on customer.id = shoppingCart.customerId
inner join orderItems on shoppingCart.id = orderItems.shoppingCartId
inner join item on orderItems.itemId = item.id
group by customer.id;

-- 3 Skapa en topp-5 lista av de mest sålda produkterna. 
select item.name as Item, sum(orderItems.quantity) as QTYsold 
from item inner join orderItems on item.id = orderItems.itemId
group by item.id order by QTYsold desc limit 5;





