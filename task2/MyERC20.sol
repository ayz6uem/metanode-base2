// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

// 测试网合约地址 0xCDaA9Aa66a0ef1cbCcc7a590A8a62df9b30C1Cea
contract  MyERC20 is IERC20 {

    address master;

    mapping(address account => uint256 balance) balances;

    mapping(address account => mapping(address spender => uint256 amount)) approvalAmount;

    constructor() {
        master = msg.sender;
    }

    modifier onlyOnwer() {
        require(msg.sender == master, "not master");
        _;
    }

    function totalSupply() external pure returns (uint256) {
        return 1000;
    }

    function decimals() external pure returns (uint8) {
        return 8;
    }

    function balanceOf(address account) external view returns (uint256) {
        return balances[account];
    }

    function transfer(address to, uint256 value) external returns (bool) {
        require(to != address(0), "invalid address");
        uint256 balance = balances[msg.sender];
        require(balance >= value, "balance not enough");
        balances[msg.sender] = balance - value;
        balances[to] += value;
        emit Transfer(msg.sender, to, value);
        return true;
    }

    function allowance(address owner, address spender) external view returns (uint256) {
        return approvalAmount[owner][spender];
    }

    function approve(address spender, uint256 value) external returns (bool) {
        approvalAmount[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) external returns (bool) {
        require(to != address(0), "invalid address");
        uint256 amount = approvalAmount[from][msg.sender];
        require(amount >= value, 'approval not enough');
        approvalAmount[from][msg.sender] = amount - value;
        uint256 balance = balances[from];
        require(balance >= value, "balance not enough");
        balances[from] = balance - value;
        balances[to] += value;
        emit Transfer(from, to, value);
        return true;
    }

    function mine(address account, uint256 value) onlyOnwer external returns(bool) {
        balances[account] = value;
        return true;
    }

}