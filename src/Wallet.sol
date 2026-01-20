// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;

contract Wallet {
    address public owner;
    uint256 public balance;

    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    error NotEnoughBalance(uint256 requested, uint256 available);

    constructor() {
        owner = msg.sender;
        balance = 0;
    }

    function deposit(uint256 amount) public {
        balance += amount;
        emit Deposit(msg.sender, amount);
    }

    function withdraw(uint256 amount) public {
        require(balance >= amount, NotEnoughBalance(amount, balance));
        balance -= amount;
        emit Withdraw(msg.sender, amount);
    }

    function transferOwnership(address newOwner) public {
        owner = newOwner;
        emit OwnershipTransferred(msg.sender, newOwner);
    }
}
