// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {FallbackTrap} from "./FallbackTrap.sol";

contract FallbackTrapFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        FallbackTrap instance = new FallbackTrap();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
