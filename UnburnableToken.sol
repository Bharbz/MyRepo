// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UnburnableToken {

    // --- Errors ---
    error TokensClaimed();
    error AllTokensClaimed();
    error UnsafeTransfer(address to);

    // --- Storage ---
    mapping(address => uint256) public balances;
    uint256 public totalSupply;
    uint256 public totalClaimed;

    mapping(address => bool) public hasClaimed;

    uint256 public constant CLAIM_AMOUNT = 1000;

    constructor() {
        totalSupply = 100_000_000;
        totalClaimed = 0; // ensure no initial value
    }

    function claim() public {
        if (hasClaimed[msg.sender]) {
            revert TokensClaimed();
        }

        if (totalClaimed + CLAIM_AMOUNT > totalSupply) {
            revert AllTokensClaimed();
        }

        hasClaimed[msg.sender] = true;

        balances[msg.sender] += CLAIM_AMOUNT;
        totalClaimed += CLAIM_AMOUNT;
    }

    function safeTransfer(address _to, uint256 _amount) public {
        if (_to == address(0) || _to.balance == 0) {
            revert UnsafeTransfer(_to);
        }

        require(balances[msg.sender] >= _amount, "Insufficient balance");

        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
    }
}

