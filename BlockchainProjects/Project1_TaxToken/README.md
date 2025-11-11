An ERC-20 token that charges a small tax on each transfer. The tax is sent to the owner.

Features:
 • transfer() with tax deduction
 • mint() only for the owner
 • Adjustable tax rate by owner

How to test in Remix:
 1. Open TaxToken.sol in Remix.
 2. Compile with Solidity version 0.8.20.
 3. Deploy using JavaScript VM, entering initial supply (e.g., 1000000).
 4. Test transfers and verify tax deduction.
 5. Change the tax rate using setTax() and observe effects.