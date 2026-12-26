"""The texts a person agrees to. Their words live in the app, in ``assets/legal``."""

from enum import StrEnum

# The date the texts were published; empty while nobody is asked to agree.
LEGAL_VERSION_PATTERN = r"[0-9]{4}-[0-9]{2}-[0-9]{2}"
LEGAL_VERSION_LENGTH = 10


class ConsentDocument(StrEnum):
    TERMS = "terms"
    PRIVACY = "privacy"
