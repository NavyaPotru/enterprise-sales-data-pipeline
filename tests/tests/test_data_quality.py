def test_positive_sales_amount():
    sales_amounts = [899.99, 259.98, 249.99, 219.98, 79.99]

    assert all(amount >= 0 for amount in sales_amounts)


def test_unique_order_ids():
    order_ids = ["O001", "O002", "O003", "O004", "O005"]

    assert len(order_ids) == len(set(order_ids))


def test_required_customer_ids():
    customer_ids = ["C001", "C002", "C003", "C004", "C005"]

    assert all(customer_id is not None for customer_id in customer_ids)
