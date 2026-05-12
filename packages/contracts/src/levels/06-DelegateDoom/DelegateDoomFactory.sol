// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {DelegateDoom} from "./DelegateDoom.sol";

contract DelegateDoomFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        DelegateDoom instance = new DelegateDoom();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
