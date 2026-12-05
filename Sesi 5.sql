select
 o.order_id,
 u.first_name,
 u.last_name,
 o.status,

case
when status='Complete' then 'Selesai'
when status='Shipped' then 'Dalam Pengiriman'
when status='Processing' then 'Diproses'
when status='Cancelled' or status='Returned' then 'Order Bermasalah'
else 'lainnya'
end as order_category

from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u
on o.user_id=u.id
;
