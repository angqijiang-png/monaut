// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

abstract contract LevelFactory {
    function createInstance(address _player) external payable virtual returns (address);
    function validateInstance(address payable _instance, address _player) external virtual returns (bool);
}
