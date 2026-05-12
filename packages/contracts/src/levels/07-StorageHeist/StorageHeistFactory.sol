// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {StorageHeist} from "./StorageHeist.sol";

contract StorageHeistFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        StorageHeist instance = new StorageHeist();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
