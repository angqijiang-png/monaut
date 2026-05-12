// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {HelloMonad} from "./HelloMonad.sol";

contract HelloMonadFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        HelloMonad instance = new HelloMonad();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
