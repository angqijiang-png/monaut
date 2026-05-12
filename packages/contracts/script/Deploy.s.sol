// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Monaut} from "../src/core/Monaut.sol";

contract Deploy is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("DEPLOYER_PRIVATE_KEY");
        vm.startBroadcast(deployerKey);

        Monaut monaut = new Monaut();
        console.log("Monaut deployed at:", address(monaut));

        vm.stopBroadcast();
    }
}
