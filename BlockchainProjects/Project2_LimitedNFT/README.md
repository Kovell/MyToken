A limited NFT collection where each address can mint only a fixed number of NFTs.

Features:
 • mint() function with per-address limit
 • Unique token IDs for each NFT

How to test in Remix:
 1. Open LimitedNFT.sol in Remix.
 2. Compile with Solidity version 0.8.20.
 3. Deploy using JavaScript VM.
 4. Call mint() multiple times and check that the limit per address is enforced.
 5. Check token ownership using ownerOf(tokenId).