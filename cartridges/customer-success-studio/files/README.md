# Customer Success Studio Cartridge (`com.kernuq.packs.customer-success-studio`)

Pure open-source (`cipher: "none"`) reference `.knq` cartridge demonstrating:

1. **Declarative Customer 360 SDUI Facet (`ui://custom/customer-facet-success-playbook`)**:
   - Declares `root.props.target: "console.customer_360"` matching `specs/sdui.schema.json`.
   - Automatically discovered by `CustomerFacetRegistry` and rendered inline inside `Customer360Drawer` with zero Go or TypeScript changes.
2. **Dual-Lock `5h / 1week` Starter Quota Policy (`res://quota/starter-5h-1w`)**:
   - Validates against `specs/quota-policy.schema.json` using `anchored_window` (18000s), `calendar_week` (Monday UTC), and `model_filter`.
3. **Customer Success MicroAgent (`harness://crm/customer-success-specialist`)**:
   - Uses `tool://builtin/customer_360` under `org://formation/customer-success-studio` to inspect customer timelines and quota health safely.
