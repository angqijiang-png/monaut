// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "./LevelFactory.sol";

contract Monaut {
    mapping(address => bool) public registeredFactories;
    mapping(address => address) public instanceToFactory;
    mapping(address => mapping(address => bool)) public hasCompleted;
    mapping(address => uint256) public playerCompletionCount;

    event LevelInstanceCreated(address indexed player, address indexed factory, address instance);
    event LevelCompleted(address indexed player, address indexed factory);

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function registerLevelFactory(address _factory) external {
        require(msg.sender == owner, "not owner");
        registeredFactories[_factory] = true;
    }

    function createLevelInstance(address _factory) external payable returns (address) {
        require(registeredFactories[_factory], "factory not registered");
        address instance = LevelFactory(_factory).createInstance{value: msg.value}(msg.sender);
        instanceToFactory[instance] = _factory;
        emit LevelInstanceCreated(msg.sender, _factory, instance);
        return instance;
    }

    function submitLevelInstance(address _instance) external {
        address factory = instanceToFactory[_instance];
        require(factory != address(0), "instance not known");
        require(!hasCompleted[msg.sender][factory], "already completed");
        bool ok = LevelFactory(factory).validateInstance(payable(_instance), msg.sender);
        require(ok, "not completed");
        hasCompleted[msg.sender][factory] = true;
        playerCompletionCount[msg.sender]++;
        emit LevelCompleted(msg.sender, factory);
    }
}
