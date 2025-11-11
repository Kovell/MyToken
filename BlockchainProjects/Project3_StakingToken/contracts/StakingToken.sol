// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract StakingToken is ERC20 {
    mapping(address => uint256) public staked;
    mapping(address => uint256) public rewards;

    uint256 public rewardRate = 10; 

    constructor(uint256 initialSupply) ERC20("StakingToken", "STK") {
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }

    function stake(uint256 amount) public {
        _transfer(msg.sender, address(this), amount);
        staked[msg.sender] += amount;
        rewards[msg.sender] += amount * rewardRate / 100;
    }

    function unstake() public {
        uint256 amount = staked[msg.sender];
        staked[msg.sender] = 0;
        _transfer(address(this), msg.sender, amount + rewards[msg.sender]);
        rewards[msg.sender] = 0;
    }
}