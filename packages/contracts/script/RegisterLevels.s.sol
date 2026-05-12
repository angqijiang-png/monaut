// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Monaut} from "../src/core/Monaut.sol";
import {HelloMonadFactory} from "../src/levels/01-HelloMonad/HelloMonadFactory.sol";
import {FallbackTrapFactory} from "../src/levels/02-FallbackTrap/FallbackTrapFactory.sol";
import {TheReentrancyFactory} from "../src/levels/03-TheReentrancy/TheReentrancyFactory.sol";
import {RandomNadFactory} from "../src/levels/04-RandomNad/RandomNadFactory.sol";
import {ParallelTrapFactory} from "../src/levels/05-ParallelTrap/ParallelTrapFactory.sol";
import {DelegateDoomFactory} from "../src/levels/06-DelegateDoom/DelegateDoomFactory.sol";
import {StorageHeistFactory} from "../src/levels/07-StorageHeist/StorageHeistFactory.sol";
import {NadOracleFactory} from "../src/levels/08-NadOracle/NadOracleFactory.sol";

contract RegisterLevels is Script {
    function run() external {
        address monautAddr = vm.envAddress("MONAUT_ADDRESS");
        require(monautAddr != address(0), "MONAUT_ADDRESS not set");

        uint256 deployerKey = vm.envUint("DEPLOYER_PRIVATE_KEY");
        vm.startBroadcast(deployerKey);

        Monaut monaut = Monaut(monautAddr);

        HelloMonadFactory f1 = new HelloMonadFactory();
        monaut.registerLevelFactory(address(f1));
        console.log("HelloMonadFactory:", address(f1));

        FallbackTrapFactory f2 = new FallbackTrapFactory();
        monaut.registerLevelFactory(address(f2));
        console.log("FallbackTrapFactory:", address(f2));

        TheReentrancyFactory f3 = new TheReentrancyFactory();
        monaut.registerLevelFactory(address(f3));
        console.log("TheReentrancyFactory:", address(f3));

        RandomNadFactory f4 = new RandomNadFactory();
        monaut.registerLevelFactory(address(f4));
        console.log("RandomNadFactory:", address(f4));

        ParallelTrapFactory f5 = new ParallelTrapFactory();
        monaut.registerLevelFactory(address(f5));
        console.log("ParallelTrapFactory:", address(f5));

        DelegateDoomFactory f6 = new DelegateDoomFactory();
        monaut.registerLevelFactory(address(f6));
        console.log("DelegateDoomFactory:", address(f6));

        StorageHeistFactory f7 = new StorageHeistFactory();
        monaut.registerLevelFactory(address(f7));
        console.log("StorageHeistFactory:", address(f7));

        NadOracleFactory f8 = new NadOracleFactory();
        monaut.registerLevelFactory(address(f8));
        console.log("NadOracleFactory:", address(f8));

        vm.stopBroadcast();
    }
}
