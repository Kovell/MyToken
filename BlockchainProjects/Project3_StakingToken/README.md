Users can stake ERC-20 tokens to earn simple rewards.

Features:
 • stake(amount) — stake tokens
 • unstake() — withdraw tokens + rewards
 • Simple reward calculation

How to test in Remix:
 1. Open StakingToken.sol in Remix.
 2. Compile with Solidity version 0.8.20.
 3. Deploy using JavaScript VM, entering initial supply.
 4. Call stake() and verify token balances decrease.
 5. Call unstake() and check that original tokens + rewards are returned.