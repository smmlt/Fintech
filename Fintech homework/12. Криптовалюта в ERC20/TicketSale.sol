// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Cinema {
    address public owner;
    uint public price;
    uint public quantity;

    mapping (address => uint) public customer;

    event Ticket(address indexed buyer, uint amount);

    constructor(uint _price, uint _available) {
        owner = msg.sender;
        price = _price;
        quantity = _available;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function buyTickets(uint _amount) public payable {
        require(_amount > 0, "Amount must be > 0");
        require(quantity >= _amount, "Not enough tickets");
        require(msg.value >= _amount * price, "Insufficient payment");

        customer[msg.sender] += _amount;
        quantity -= _amount;

        uint refund = msg.value - (_amount * price);
        if (refund > 0) {
            (bool success, ) = payable(msg.sender).call{value: refund}("");
            require(success, "Refund failed");
        }

        emit Ticket(msg.sender, _amount);
    }

    function withdraw() public onlyOwner {
        uint balance = address(this).balance;
        require(balance > 0, "No funds");

        (bool success, ) = payable(owner).call{value: balance}("");
        require(success, "Withdraw failed");
    }

    receive() external payable {}
}
