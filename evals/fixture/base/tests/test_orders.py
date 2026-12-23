import unittest
from decimal import Decimal

from shop.orders import Order, OrderStatus


class OrderTest(unittest.TestCase):
    def test_an_order_keeps_its_total(self):
        self.assertEqual(Order(OrderStatus.PAID, Decimal("12.50")).total, Decimal("12.50"))
