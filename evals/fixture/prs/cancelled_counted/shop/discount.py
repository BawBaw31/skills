from decimal import ROUND_HALF_UP, Decimal

from shop.orders import Order

LOYALTY_THRESHOLD = 5
LOYALTY_RATE = Decimal("0.10")
LOYALTY_CAP = Decimal("20.00")


def loyalty_total(total: Decimal, history: list[Order]) -> Decimal:
    paid = len(history)
    if paid < LOYALTY_THRESHOLD:
        return total
    discount = min(total * LOYALTY_RATE, LOYALTY_CAP)
    return (total - discount).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
