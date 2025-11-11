// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract SimpleDEX {
    IERC20 public tokenA;
    IERC20 public tokenB;
    uint256 public rate = 100; 

    constructor(address _tokenA, address _tokenB) {
        tokenA = IERC20(_tokenA);
        tokenB = IERC20(_tokenB);
    }

    function swapAforB(uint256 amountA) public {
        uint256 amountB = amountA * rate;
        require(tokenB.balanceOf(address(this)) >= amountB, "Not enough B");
        tokenA.transferFrom(msg.sender, address(this), amountA);
        tokenB.transfer(msg.sender, amountB);
    }

    function swapBforA(uint256 amountB) public {
        uint256 amountA = amountB / rate;
        require(tokenA.balanceOf(address(this)) >= amountA, "Not enough A");
        tokenB.transferFrom(msg.sender, address(this), amountB);
        tokenA.transfer(msg.sender, amountA);
    }
}