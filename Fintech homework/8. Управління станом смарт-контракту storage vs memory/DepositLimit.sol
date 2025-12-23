// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DepositLimit {
    uint public constant MIN_DEPOSIT = 0.01 ether;

    receive() external payable {
        require(msg.value >= MIN_DEPOSIT, "too small");
    }
}
