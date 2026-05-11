#!/usr/bin/env python3
"""คำนวณภาษีรายได้แบบขั้นบันได (รายได้เป็นจำนวนเต็ม)."""

from typing import Optional

BRACKETS = (
    (0, 10_000, 0),
    (10_001, 20_000, 10),
    (20_001, None, 20),
)


def calculate_income_tax(income: int) -> int:
    if income < 0:
        raise ValueError("รายได้ต้องไม่ติดลบ")

    tax = 0
    if income > 10_000:
        taxable = min(income, 20_000) - 10_000
        tax += taxable * 10 // 100
    if income > 20_000:
        taxable = income - 20_000
        tax += taxable * 20 // 100
    return tax


def format_bracket_label(lower: int, upper: Optional[int]) -> str:
    if upper is None:
        return f"เกินจาก {lower - 1:,}"
    return f"{lower:,} - {upper:,}"


def taxable_in_bracket(income: int, lower: int, upper: Optional[int]) -> int:
    if upper is None:
        return max(income - 20_000, 0)
    if upper == 10_000:
        return min(income, 10_000)
    return max(min(income, upper) - 10_000, 0)


def describe_tax(income: int) -> str:
    lines = [f"รายได้ {income:,} THB", ""]

    for lower, upper, rate in BRACKETS:
        taxable = taxable_in_bracket(income, lower, upper)
        bracket_tax = taxable * rate // 100
        label = format_bracket_label(lower, upper)
        lines.append(f"{label:<20} => {taxable:>7,} = {bracket_tax:,} THB")

    total = calculate_income_tax(income)
    lines.extend(["", f"Total tax = {total:,} THB"])
    return "\n".join(lines)


def main() -> None:
    try:
        raw = input("รายได้ต่อปี (THB): ").strip().replace(",", "")
        income = int(raw)
    except ValueError:
        print("กรุณาระบุรายได้เป็นจำนวนเต็ม")
        return

    print()
    print(describe_tax(income))
    print(f"เสียภาษี {calculate_income_tax(income):,} THB")


if __name__ == "__main__":
    main()
