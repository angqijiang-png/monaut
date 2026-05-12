// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Monaut} from "../../src/core/Monaut.sol";
import {LevelFactory} from "../../src/core/LevelFactory.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract MockLevel {
    bool public shouldValidate;

    constructor(bool _shouldValidate) {
        shouldValidate = _shouldValidate;
    }
}

contract MockFactory is LevelFactory {
    bool public validateResult;

    constructor(bool _validateResult) {
        validateResult = _validateResult;
    }

    function createInstance(address) external payable override returns (address) {
        MockLevel instance = new MockLevel(validateResult);
        return address(instance);
    }

    function validateInstance(address payable, address) external override returns (bool) {
        return validateResult;
    }
}

contract MonautTest is Test {
    Monaut public monaut;
    address public owner;
    address public player;

    function setUp() public {
        owner = address(this);
        player = makeAddr("player");
        monaut = new Monaut();
    }

    function test_onlyOwnerCanRegisterFactory() public {
        MockFactory factory = new MockFactory(true);
        vm.prank(player);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, player));
        monaut.registerLevelFactory(address(factory));
    }

    function test_ownerCanRegisterFactory() public {
        MockFactory factory = new MockFactory(true);
        monaut.registerLevelFactory(address(factory));
        assertTrue(monaut.registeredFactories(address(factory)));
    }

    function test_createLevelInstanceRevertsForUnregistered() public {
        MockFactory factory = new MockFactory(true);
        vm.prank(player);
        vm.expectRevert("factory not registered");
        monaut.createLevelInstance(address(factory));
    }

    function test_createLevelInstanceSuccess() public {
        MockFactory factory = new MockFactory(true);
        monaut.registerLevelFactory(address(factory));

        vm.prank(player);
        address instance = monaut.createLevelInstance(address(factory));

        assertTrue(instance != address(0));
        assertEq(monaut.instanceToFactory(instance), address(factory));
    }

    function test_submitLevelInstanceSuccess() public {
        MockFactory factory = new MockFactory(true);
        monaut.registerLevelFactory(address(factory));

        vm.prank(player);
        address instance = monaut.createLevelInstance(address(factory));

        vm.prank(player);
        monaut.submitLevelInstance(instance);

        assertTrue(monaut.hasCompleted(player, address(factory)));
        assertEq(monaut.playerCompletionCount(player), 1);
    }

    function test_submitLevelInstanceRevertsIfNotCompleted() public {
        MockFactory factory = new MockFactory(false);
        monaut.registerLevelFactory(address(factory));

        vm.prank(player);
        address instance = monaut.createLevelInstance(address(factory));

        vm.prank(player);
        vm.expectRevert("not completed");
        monaut.submitLevelInstance(instance);
    }

    function test_submitLevelInstanceRevertsIfAlreadyCompleted() public {
        MockFactory factory = new MockFactory(true);
        monaut.registerLevelFactory(address(factory));

        vm.prank(player);
        address instance = monaut.createLevelInstance(address(factory));

        vm.prank(player);
        monaut.submitLevelInstance(instance);

        vm.prank(player);
        vm.expectRevert("already completed");
        monaut.submitLevelInstance(instance);
    }

    function test_submitRevertsForUnknownInstance() public {
        vm.prank(player);
        vm.expectRevert("instance not known");
        monaut.submitLevelInstance(address(0xdead));
    }
}
