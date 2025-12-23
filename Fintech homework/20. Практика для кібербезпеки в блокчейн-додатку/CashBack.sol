// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Cashback {
    address public owner;
    uint public percent;

    event Purchase(address indexed buyer, uint revenue, uint cashback);

    constructor(uint cashbackPercent) {
        require(cashbackPercent <= 80, "Cashback too high");
        owner = msg.sender;
        percent = cashbackPercent;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function makePurchase() public payable {
        require(msg.value > 0, "Zero value");
        uint cashback = (msg.value * percent) / 100;
        uint revenue = msg.value - cashback;

        (bool success, ) = payable(msg.sender).call{value: cashback}("");
        require(success, "Cashback failed");

        emit Purchase(msg.sender, revenue, cashback);
    }
}
