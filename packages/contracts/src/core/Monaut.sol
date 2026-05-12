// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "./LevelFactory.sol";
import {Ownable2Step, Ownable} from "@openzeppelin/contracts/access/Ownable2Step.sol";

contract Monaut is Ownable2Step {
    mapping(address => bool) public registeredFactories;
    mapping(address => address) public instanceToFactory;
    mapping(address => mapping(address => bool)) public hasCompleted;
    mapping(address => uint256) public playerCompletionCount;

    event LevelInstanceCreated(address indexed player, address indexed factory, address instance);
    event LevelCompleted(address indexed player, address indexed factory);

    constructor() Ownable(msg.sender) {}

    function registerLevelFactory(address _factory) external onlyOwner {
        registeredFactories[_factory] = true;
    }

    // L-1: validate instance address before recording
    function createLevelInstance(address _factory) external payable returns (address) {
        require(registeredFactories[_factory], "factory not registered");
        address instance = LevelFactory(_factory).createInstance{value: msg.value}(msg.sender);
        require(instance != address(0), "factory returned zero address");
        require(instanceToFactory[instance] == address(0), "instance address collision");
        instanceToFactory[instance] = _factory;
        emit LevelInstanceCreated(msg.sender, _factory, instance);
        return instance;
    }

    // M-1: CEI — state updates before external call
    function submitLevelInstance(address _instance) external {
        address factory = instanceToFactory[_instance];
        require(factory != address(0), "instance not known");
        require(!hasCompleted[msg.sender][factory], "already completed");
        hasCompleted[msg.sender][factory] = true;
        playerCompletionCount[msg.sender]++;
        bool ok = LevelFactory(factory).validateInstance(payable(_instance), msg.sender);
        require(ok, "not completed");
        emit LevelCompleted(msg.sender, factory);
    }
}
