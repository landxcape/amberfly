# CSV Import Configuration

Amberfly supports configuring CSV imports through either the **Guided** form or **Edit JSON** inside **More → Backup & CSV → CSV Importer Config**. Both modes edit the same configuration object.

You can also tap **Copy template** in JSON mode to copy a full example containing every supported key.

## Full Example

```json
{
  "preset_id": "custom",
  "name": "Custom Bank CSV",
  "columns": {
    "type": "TYPE",
    "date": "DATE",
    "amount": "AMOUNT",
    "currency_code": "CURRENCY",
    "source_name": "SOURCE",
    "destination_name": "DESTINATION",
    "category_name": "CATEGORY",
    "description": "DESCRIPTION",
    "notes": "NOTES",
    "external_id": "EXTERNAL_ID",
    "tags": "TAGS"
  },
  "date_format": "iso",
  "type_mapping": {
    "Credit": "deposit",
    "Debit": "withdrawal",
    "Transfer": "transfer"
  },
  "transfer_delimiter": "->",
  "empty_category_values": ["-"],
  "default_deposit_source": "General Income",
  "default_withdrawal_destination": "General Expense",
  "reconciliation_categories": ["Balance Adjustment"],
  "expense_category_aliases": {
    "Dining": "Food"
  },
  "expense_account_aliases": {
    "Dining": "Corner Cafe"
  },
  "revenue_account_aliases": {
    "Payroll": "Employer"
  },
  "rules": [
    {
      "when": {
        "type": "withdrawal",
        "category_in": ["Shopping"],
        "notes_contains_any": ["refund"]
      },
      "then": {
        "set_type": "deposit",
        "set_category": "Refunds",
        "add_tags": ["refund"]
      }
    }
  ]
}
```

## Keys

- `preset_id`: `standard_firefly`, `money_manager`, or `custom`.
- `name`: Display name for the active profile.
- `columns`: Case-insensitive CSV header mappings.
  - Required: `type`, `date`, `amount`.
  - Account mode: either `source_name` + `destination_name`, or a single `account` column (transfers are split on `transfer_delimiter`).
  - Optional: `currency_code`, `category_name`, `description`, `notes`, `external_id`, `tags`.
- `date_format`: Supported values:
  - `iso` (ISO-8601)
  - `MMM d, yyyy h:mm a`
  - `dd/MM/yyyy` (or `dd-MM-yyyy`, optional time)
  - `MM/dd/yyyy` (or `MM-dd-yyyy`, optional time)
- `type_mapping`: Maps CSV type strings to `deposit`, `withdrawal`, `transfer`, or `reconciliation`.
- `transfer_delimiter`: Delimiter used to split transfers in single-account mode (default `->`).
- `empty_category_values`: CSV category strings treated as blank (default `["-"]`).
- `default_deposit_source`: Fallback revenue account name (default `General Income`).
- `default_withdrawal_destination`: Fallback expense account name (default `General Expense`).
- `reconciliation_categories`: Categories converted into `reconciliation` transactions.
- `expense_category_aliases`: Maps CSV expense categories to Firefly category names.
- `expense_account_aliases`: Maps CSV expense categories to Firefly expense account names.
- `revenue_account_aliases`: Maps CSV income categories to Firefly revenue account names.
- `rules`: Ordered list of conditional rules evaluated before alias/reconciliation resolution.
  - `when` (all present fields must match): `date` (`YYYY-MM-DD`), `type`, `category`, `category_in`, `amount`, `amount_in`, `notes_equals`, `notes_contains_any`.
  - `then` (actions to apply): `set_type`, `set_category` (use `""` to clear), `set_source_name`, `set_destination_name`, `add_tags`.

## Validation & Safety

- When editing, importing `.json`, or switching from **Edit JSON** to **Guided**, Amberfly validates strictly: unknown keys, unsupported `date_format`, and invalid transaction types are rejected without losing your previous config.
- Existing saved configs continue to load leniently on app startup so upgrades never wipe stored settings.
- Imported rows follow Firefly III validation parity: zero or oversized amounts (`>= 10019092020`), pre-1970 dates, unknown explicit currencies, invalid transfer pairs, and non-asset reconciliations are skipped with warnings; description, notes, names, and tags are clamped to server limits; per-row multi-currency decimal places and symbols are preserved.
