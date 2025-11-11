// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TaxToken is ERC20, Ownable {
    uint256 public taxPercent = 2;

    constructor(uint256 initialSupply) ERC20("TaxToken", "TAX") {
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }

    function setTax(uint256 newTax) public onlyOwner {
        taxPercent = newTax;
    }

    function _transfer(address sender, address recipient, uint256 amount) internal override {
        uint256 tax = amount * taxPercent / 100;
        uint256 afterTax = amount - tax;
        super._transfer(sender, owner(), tax);
        super._transfer(sender, recipient, afterTax);
    }
}