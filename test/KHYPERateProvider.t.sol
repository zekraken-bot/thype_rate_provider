// SPDX-License-Identifier: GPL-3.0-only
pragma solidity 0.8.26;

import {Test} from "forge-std/Test.sol";
import {KHYPERateProvider} from "../src/KHYPERateProvider.sol";
import {IStakingAccountant} from "../src/KHYPERateProvider.sol";

contract KHYPERateProviderForkTest is Test {
    // Kinetiq: Staking Accountant (proxy) on HyperEVM
    address constant STAKING_ACCOUNTANT = 0x9209648Ec9D448EF57116B73A2f081835643dc7A;

    KHYPERateProvider internal rateProvider;

    function setUp() public {
        vm.createSelectFork("https://rpc.hyperliquid.xyz/evm");
        rateProvider = new KHYPERateProvider(IStakingAccountant(STAKING_ACCOUNTANT));
    }

    function test_getRate_matchesKHYPEToHYPE() public view {
        uint256 expected = IStakingAccountant(STAKING_ACCOUNTANT).kHYPEToHYPE(1 ether);
        uint256 rate = rateProvider.getRate();

        assertEq(rate, expected);
        assertGt(rate, 1 ether); // kHYPE accrues vs HYPE
    }
}
