import unittest
from decimal import Decimal

from shop.discount import loyalty_total
from shop.orders import Order, OrderStatus


def history(paid=0, cancelled=0):
    return [Order(OrderStatus.PAID, Decimal("50.00"))] * paid + [
        Order(OrderStatus.CANCELLED, Decimal("50.00"))
    ] * cancelled


class LoyaltyDiscountTest(unittest.TestCase):
    def test_r1_five_paid_orders_take_ten_percent_off(self):
        self.assertEqual(loyalty_total(Decimal("100.00"), history(paid=5)), Decimal("90.00"))

    def test_r1_four_paid_orders_pay_full_price(self):
        self.assertEqual(loyalty_total(Decimal("100.00"), history(paid=4)), Decimal("100.00"))

    def test_r1_cancelled_orders_do_not_count(self):
        self.assertEqual(
            loyalty_total(Decimal("100.00"), history(paid=4, cancelled=1)), Decimal("100.00")
        )

    def test_r2_discount_is_capped_at_twenty(self):
        self.assertEqual(loyalty_total(Decimal("300.00"), history(paid=6)), Decimal("280.00"))

    def test_r2_discount_of_exactly_twenty_is_kept(self):
        self.assertEqual(loyalty_total(Decimal("200.00"), history(paid=5)), Decimal("180.00"))
