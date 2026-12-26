"""Words in an item's name that mean goods nobody may sell here.

Only clear words are listed: a wrong refusal stops an honest shop. What slips
through is left to buyers' reports. The terms in ``assets/legal`` name the
same groups; most medicines cannot be told from a name.
"""

from __future__ import annotations

import re
import unicodedata

# Uzbek words, which may carry an ending: "sigaretlar", "arog'i".
_UZBEK = (
    "aroq|arog|konyak|viski|vodka|pivo|vino|shampan|tekila|likyor"
    "|sigaret|sigareta|sigara|tamaki|nosvoy|nasvay|veyp|vape|iqos|snyus"
    "|ароқ|арақ|тамаки|носвой"
    "|miltiq|toʻpponcha|geroin|kokain|marixuana|gashish|mefedron|antibiotik"
).replace("ʻ", "")
_UZBEK_ENDING = "(?:lar)?(?:i|si|ni|ning|лар|и|си|ни)?"
_EXACT = (
    "водка|водки|коньяк|коньяки|виски|пиво|вино|вина|шампанское|текила|ликер|самогон"
    "|сигарета|сигареты|сигара|сигары|табак|насвай|вейп|вейпы|айкос|снюс"
    "|ружье|винтовка|героин|кокаин|марихуана|гашиш|мефедрон"
    "|антибиотик|антибиотики|лекарство|лекарства"
    "|whisky|whiskey|cognac|cigarette|cigarettes|tobacco"
)
_PROHIBITED = re.compile(f"(?:{_UZBEK}){_UZBEK_ENDING}|{_EXACT}")

# "Vino uchun qadah", "бокал для вина", "сумка цвета коньяк".
_BEFORE = {"для", "под", "от", "против", "цвет", "цвета", "for", "anti"}
_AFTER = {"uchun", "учун", "rang", "rangli", "qarshi"}
# "Alkogolsiz pivo", "o'yinchoq miltiq".
_HARMLESS = re.compile(
    "alkogolsiz|алкоголсиз|безалкогольн|oyinchoq|уйинчок|игрушечн|игрушка"
)
_APOSTROPHES = re.compile("['`´ʻʼ‘’]")


def names_prohibited_goods(title: str) -> bool:
    text = unicodedata.normalize("NFKC", title).lower().replace("ё", "е")
    text = _APOSTROPHES.sub("", text)
    if _HARMLESS.search(text):
        return False
    words = re.findall(r"\w+", text)
    return any(
        _PROHIBITED.fullmatch(word)
        and not _BEFORE.intersection(words[max(0, i - 1) : i])
        and not _AFTER.intersection(words[i + 1 : i + 2])
        for i, word in enumerate(words)
    )
