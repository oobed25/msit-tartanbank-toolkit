import sys
from bank import Ledger

def main():
    print("Running process.py")
    if len(sys.argv) != 3:
        print("Usage: python3 process.py <input_csv> <output_report>")
        sys.exit(1)

    input_path = sys.argv[1]
    output_path = sys.argv[2]

    ledger = Ledger()
    deposit_total = 0.0
    deposit_count = 0

    with open(input_path, "r") as f:
        lines = f.readlines()

    for line in lines[1:]:  # skip header
        line = line.strip()
        if not line:
            continue
        account_id, txn_type, amount_str = line.split(",")
        amount = float(amount_str)
        ledger.apply(account_id, txn_type, amount)

        if txn_type == "deposit":
            deposit_total += amount
            deposit_count += 1

    avg_deposit = deposit_total / deposit_count if deposit_count else 0.0

    with open(output_path, "w") as f:
        f.write("=== Account Balances ===\n")
        for line in ledger.summary():
            f.write(line + "\n")

        f.write(f"\nTotal transactions processed: "
                f"{sum(a.transaction_count for a in ledger.accounts.values())}\n")

        f.write(f"\n=== Deposit Summary ===\n")
        f.write(f"Total value of all deposits: {deposit_total:.2f}\n")
        f.write(f"Average deposit amount: {avg_deposit:.2f}\n")

        f.write(f"\n=== Flagged Withdrawals (declined) ===\n")
        if ledger.flagged:
            for item in ledger.flagged:
                f.write(f"{item['account_id']}: attempted withdrawal of "
                        f"{item['amount']:.2f} declined (insufficient funds)\n")
        else:
            f.write("None\n")

if __name__ == "__main__":
    main()