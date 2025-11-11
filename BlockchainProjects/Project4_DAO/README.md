A simple DAO where token holders or participants can create proposals and vote.

Features:
 • createProposal(description) — submit new proposals
 • vote(proposalId) — vote for a proposal
 • executeProposal(proposalId) — execute if votes > 0

How to test in Remix:
 1. Open SimpleDAO.sol in Remix.
 2. Compile with Solidity version 0.8.20.
 3. Deploy using JavaScript VM.
 4. Create proposals, vote from different accounts, and execute proposals.