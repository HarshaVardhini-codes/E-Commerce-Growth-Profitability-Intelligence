# Initial Data Audit

## Dataset overview

| Table | Records |
|---|---:|
| Customers | 24 |
| Orders | 40 |
| Products | 20 |
| Order Items | 63 |

## Findings

1. No duplicate primary IDs were found.
2. No broken relationships were found between customers, orders, products and order items.
3. No invalid product prices, order-item quantities, unit prices or negative order totals were found in the checks performed.
4. The selected missing-value checks returned zero.
5. There are 27 delivered orders, 4 processing orders, 3 returned orders, 3 cancelled orders and 3 shipped orders.
6. All 20 products currently show zero stock.

## Data limitations

- The zero-stock result requires further investigation.
- Historical inventory data is not yet available.
- Profitability calculations must account for actual order-item selling prices and product costs.
- Order totals must be reconciled against item-level amounts before being used interchangeably.

## Next step

Investigate customer behaviour, product performance, sales trends and profitability.