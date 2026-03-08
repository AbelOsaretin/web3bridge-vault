// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/MultiSigVault.sol";

contract MultiSigVaultTest is Test {
    MultiSigVault public vault;
    address[] public testOwners;

    function setUp() public {
        testOwners.push(address(1));
        testOwners.push(address(2));
        // Initialize with 2 owners, 1 confirmation required 
        vault = new MultiSigVault(testOwners, 1);
    }

    function testProofOfExistence() public {
        vm.prank(address(1)); // Simulate call from owner [cite: 137]
        vault.verifyDocument("Web3Bridge Cohort XIV");
    }
}