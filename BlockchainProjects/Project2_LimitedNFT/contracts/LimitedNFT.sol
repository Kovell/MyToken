// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract LimitedNFT is ERC721, Ownable {
    uint256 public nextTokenId;
    uint256 public maxPerAddress = 3;
    mapping(address => uint256) public mintedCount;

    constructor() ERC721("LimitedNFT", "LNFT") {}

    function mint() public {
        require(mintedCount[msg.sender] < maxPerAddress, "Limit reached");
        _safeMint(msg.sender, nextTokenId);
        mintedCount[msg.sender]++;
        nextTokenId++;
    }
}