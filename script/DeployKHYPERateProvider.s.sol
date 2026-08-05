// SPDX-License-Identifier: GPL-3.0-only
pragma solidity 0.8.26;

import {Script, console2} from "forge-std/Script.sol";
import {KHYPERateProvider, IStakingAccountant} from "../src/KHYPERateProvider.sol";

contract DeployKHYPERateProvider is Script {
    // Kinetiq: Staking Accountant (proxy) on HyperEVM
    address constant STAKING_ACCOUNTANT = 0x9209648Ec9D448EF57116B73A2f081835643dc7A;

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);
        KHYPERateProvider rateProvider =
            new KHYPERateProvider(IStakingAccountant(STAKING_ACCOUNTANT));
        vm.stopBroadcast();

        console2.log("KHYPERateProvider:", address(rateProvider));
        console2.log("getRate():", rateProvider.getRate());
    }
}
