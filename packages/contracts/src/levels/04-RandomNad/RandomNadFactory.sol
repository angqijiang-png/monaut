// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {RandomNad} from "./RandomNad.sol";

contract RandomNadFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        RandomNad instance = new RandomNad();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
