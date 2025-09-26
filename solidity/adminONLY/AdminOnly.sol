// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

contract AminOnly {
    address public owner;
    uint public tresureAmount;
    mapping(address => uint) public AllowedWithdrawal;
    mapping(address => bool) public haswithdrawal;

    constructor() {
        owner = msg.sender;
    }

    modifier OnlyOwner() {
        require(msg.sender == owner, "only owner can call this function");
        _;
    }

    function addTresure(uint _addtresure) public OnlyOwner {
        tresureAmount += _addtresure;
    }

    function OnlyAllowedAre(address user, uint amount) public OnlyOwner {
        require(amount <= tresureAmount, "Amount exceeds treasure");
        AllowedWithdrawal[user] = amount;
    }

    function withdraw(uint amount) public {
        if (msg.sender == owner) {
            require(amount <= tresureAmount, "Amount exceeds treasure");
            tresureAmount -= amount;
            return;
        }

        uint allowed = AllowedWithdrawal[msg.sender];
        require(allowed > 0, "Not allowed to withdraw");
        require(!haswithdrawal[msg.sender], "You already withdrawn your treasure");
        require(allowed <= tresureAmount, "Not enough treasure available");
        require(amount <= allowed, "Amount is not allowed");

        AllowedWithdrawal[msg.sender] = 0;
        tresureAmount -= amount;
        haswithdrawal[msg.sender] = true;
    }

    function getchangeallowed(address user) public OnlyOwner {
        haswithdrawal[user] = false;
    }

    function changeowner(address user) public OnlyOwner {
        require(user != address(0), "New owner cannot be zero address"); // Corrected
        owner = user;
    }
}
