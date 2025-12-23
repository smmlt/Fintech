// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract OwnerCheck {
    address public immutable owner;
    bool public isOn;

    constructor() {
        owner = msg.sender;
    }

    function checkout() external {
        require(msg.sender == owner, "Not owner!");
        isOn = !isOn;
    }
}
