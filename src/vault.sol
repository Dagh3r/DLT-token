// SPDX-License-Identifier: Use if ur gay
pragma solidity ^0.8.13;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Vault {
    // in this contract, the user deposits delta coin, to get corresponding amount of Rebase coin
    // flow:
    // 1- User deposits amount x of DLT
    // 2- Vault will mint x amount of rDLT
    // 3- Vault will send this amount to the user

    error Vault__AmountMustBeGreaterThanZero();

    address[] public depositers;
    mapping(address => uint256) public addressToDepositAmount;

    modifier notZero (uint256 amount) {
        if(amount <= 0) revert Vault__AmountMustBeGreaterThanZero();
        _;
    }

    function deposit(uint256 amount) notZero(amount) public{
        // register the amount deposited (Keep in mind CEI)
        // to do: run a check to see the user actual has the balance to deposit the amount specified
        depositers.push(msg.sender);
        addressToDepositAmount[msg.sender] += amount;

        // to do: send equal amount of rDLT to user
    }

    function withdraw(uint256 amount) notZero(amount) public{
        // do it later
    }

}

