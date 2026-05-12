// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {NadOracle} from "./NadOracle.sol";

contract NadOracleFactory is LevelFactory {
    function createInstance(address) external payable override returns (address) {
        NadOracle instance = new NadOracle();
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        // TODO by Angqi
        return false;
    }
}
