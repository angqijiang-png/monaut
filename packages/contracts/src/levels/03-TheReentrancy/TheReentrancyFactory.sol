// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {TheReentrancy} from "./TheReentrancy.sol";

contract TheReentrancyFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        TheReentrancy instance = new TheReentrancy();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
