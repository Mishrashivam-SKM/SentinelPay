## Mandatory Rules

The architecture must assume a ₹0 budget.

Do not recommend any service that requires:
- Credit card verification
- Mandatory paid plan
- Paid API keys
- Usage-based billing for core functionality

Preferred order:

1. Native platform capabilities
2. Open-source libraries
3. Free hosted services
4. Self-hostable solutions
5. Paid services only as optional future upgrades

Every external dependency must include:
- Why it was chosen
- License
- Free-tier limitations
- Migration strategy if the project scales

Never make the product dependent on a paid AI provider.

All AI integrations must be swappable through an abstraction layer.