"""Checkout fulfillment request values."""

from enum import StrEnum


class CheckoutFulfillmentType(StrEnum):
    PICKUP = "pickup"
    DELIVERY = "delivery"
    SERVICE_AT_LOCATION = "service_at_location"

    @property
    def needs_address(self) -> bool:
        """The shop comes to the buyer, so it has to know where."""
        return self is not CheckoutFulfillmentType.PICKUP


class DeliveryProblem(StrEnum):
    """Why an order cannot be brought to the buyer. Also used as API error codes."""

    DELIVERY_UNAVAILABLE = "delivery_unavailable"
    ADDRESS_REQUIRED = "address_required"
    BRANCH_REQUIRED = "branch_required"
    OUT_OF_DELIVERY_AREA = "out_of_delivery_area"


DELIVERY_PROBLEM_MESSAGES = {
    DeliveryProblem.DELIVERY_UNAVAILABLE: "This business does not deliver.",
    DeliveryProblem.ADDRESS_REQUIRED: "Choose one of your saved addresses.",
    DeliveryProblem.BRANCH_REQUIRED: "Choose the branch that should serve this order.",
    DeliveryProblem.OUT_OF_DELIVERY_AREA: "The address is outside the delivery area.",
}
