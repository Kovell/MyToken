// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleDAO {
    struct Proposal {
        string description;
        uint256 votes;
        bool executed;
    }

    Proposal[] public proposals;
    mapping(address => bool) public hasVoted;

    function createProposal(string memory description) public {
        proposals.push(Proposal(description, 0, false));
    }

    function vote(uint proposalId) public {
        require(!hasVoted[msg.sender], "Already voted");
        proposals[proposalId].votes++;
        hasVoted[msg.sender] = true;
    }

    function executeProposal(uint proposalId) public {
        Proposal storage p = proposals[proposalId];
        require(!p.executed, "Already executed");
        require(p.votes > 0, "No votes");
        p.executed = true;
    }
}