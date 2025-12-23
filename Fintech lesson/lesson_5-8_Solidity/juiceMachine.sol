// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract JuiceMachine {
    error NotEnoughEth(uint256 required, uint256 sent);

    enum Flavor { Apple, Orange }

    uint256 public constant APPLE_PRICE = 0.001811 * 1e18 wei;
    uint256 public constant ORANGE_PRICE = 0.002058 ether;

    mapping(address => uint256[2]) public purchases;

    event Completed(address indexed client, Flavor flavor);

    function buyApple() external payable {
        if (msg.value < APPLE_PRICE) revert NotEnoughEth(APPLE_PRICE, msg.value);
        purchases[msg.sender][uint256(Flavor.Apple)]++;
        emit Completed(msg.sender, Flavor.Apple);
        _refundMoney(APPLE_PRICE);
    }

    function buyOrange() external payable {
        if (msg.value < ORANGE_PRICE) revert NotEnoughEth(ORANGE_PRICE, msg.value);
        purchases[msg.sender][uint256(Flavor.Orange)]++;
        emit Completed(msg.sender, Flavor.Orange);
        _refundMoney(ORANGE_PRICE);
    }

    function _refundMoney(uint256 price) private {
        if (msg.value > price){
            uint256 refund = msg.value - price;
        }
    }

}