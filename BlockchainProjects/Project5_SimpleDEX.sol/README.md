A basic decentralized exchange allowing swapping between two ERC-20 tokens at a fixed rate.

Features:
 • swapAforB(amountA) — swap token A for B
 • swapBforA(amountB) — swap token B for A
 • Owner can pre-fund contract for liquidity

How to test in Remix:
 1. Deploy two ERC-20 tokens first (TokenA and TokenB).
 2. Open SimpleDEX.sol in Remix.
 3. Deploy SimpleDEX, passing addresses of TokenA and TokenB.
 4. Approve token transfers from accounts and test swaps using swapAforB() and swapBforA().