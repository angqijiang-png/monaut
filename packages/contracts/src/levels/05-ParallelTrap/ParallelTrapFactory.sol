// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {ParallelTrap} from "./ParallelTrap.sol";

contract ParallelTrapFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        ParallelTrap instance = new ParallelTrap();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
