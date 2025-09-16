// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract UseWallet {
    // string public TokenName;
    // string public Ticker;
    mapping(address => uint256) public balances;

    event Deposit(address indexed user, uint256 amount);
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);

    // constructor(string memory _tokenName, string memory _ticker) {
    //     TokenName = _tokenName;
    //     Ticker = _ticker;
    // }

    // Deposit ETH into the contract
    function deposit() external payable {
        require(msg.value > 0, "Must deposit more than 0");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // Transfer funds to another user within the contract
    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        require(to != address(0), "Cannot transfer to zero address");
        require(to != msg.sender, "Cannot transfer to yourself");

        balances[msg.sender] -= amount;
        balances[to] += amount;

        emit Transfer(msg.sender, to, amount);
    }

    // Withdraw funds from the contract
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Withdrawal failed");

        emit Withdrawal(msg.sender, amount);
    }

    // Get balance of a user
    function getBalance(address user) external view returns (uint256) {
        return balances[user];
    }

    // Get contract's total ETH balance
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
