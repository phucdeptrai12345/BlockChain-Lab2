// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "./ExampleExternalContract.sol";

contract Staker {
    mapping(address => uint256) public balances;
    uint256 public constant threshold = 1 ether;

    ExampleExternalContract public exampleExternalContract;

    uint256 public deadline;
    bool public openForWithdraw;
    bool public executed;

    event Stake(address indexed staker, uint256 amount);

    modifier notCompleted() {
        require(!exampleExternalContract.completed(), "Completed");
        _;
    }

    constructor(address exampleExternalContractAddress) {
        exampleExternalContract = ExampleExternalContract(exampleExternalContractAddress);
        deadline = block.timestamp + 30 seconds; // local test
    }

    function stake() public payable notCompleted {
        require(msg.value > 0, "No ETH sent");
        balances[msg.sender] += msg.value;
        emit Stake(msg.sender, msg.value);
    }

    receive() external payable {
        stake();
    }

    function timeLeft() public view returns (uint256) {
        if (block.timestamp >= deadline) return 0;
        return deadline - block.timestamp;
    }

    function execute() public notCompleted {
        require(block.timestamp >= deadline, "Deadline not reached");
        require(!executed, "Already executed");
        executed = true;

        if (address(this).balance >= threshold) {
            exampleExternalContract.complete{value: address(this).balance}();
        } else {
            openForWithdraw = true;
        }
    }

    function withdraw() public notCompleted {
        require(openForWithdraw, "Withdraw not open");

        uint256 amount = balances[msg.sender];
        require(amount > 0, "No balance");

        balances[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
    }
}
