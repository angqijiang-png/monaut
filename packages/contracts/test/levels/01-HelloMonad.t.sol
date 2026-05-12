// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {HelloMonad} from "../../src/levels/01-HelloMonad/HelloMonad.sol";
import {HelloMonadFactory} from "../../src/levels/01-HelloMonad/HelloMonadFactory.sol";

contract HelloMonadTest is Test {
    HelloMonadFactory factory; // 工厂合约,负责创建实例和验证通关
    address player;            // 模拟玩家地址

    // setUp: 每个 test_* 函数执行前都会自动运行。
    // 这里统一初始化工厂和玩家地址,避免每个测试里重复写。
    function setUp() public {
        factory = new HelloMonadFactory();
        // makeAddr 是 forge-std 工具函数,用字符串生成确定性的地址,
        // 比直接写 address(0x1234) 更具可读性,且不同标签保证不同地址。
        player = makeAddr("player");
    }

    // 测试 1: 验证正常通关路径——玩家本人调用 greet() 后,validateInstance 应返回 true。
    // 这是"黄金路径"测试,确保整个通关流程在正确操作下能走通。
    function test_PlayerCanComplete() public {
        // 工厂为玩家创建一个独立的关卡实例
        address instance = factory.createInstance(player);

        // vm.prank(player): 让下一笔交易的 msg.sender 变成 player。
        // 这模拟"玩家本人"调用 greet(),使 greeter 被记录为 player 地址。
        vm.prank(player);
        HelloMonad(instance).greet();

        // validateInstance 读取 isGreeted(true) 且 greeter(player) == player,
        // 两个条件都满足,应该返回 true。
        bool ok = factory.validateInstance(payable(instance), player);
        assertTrue(ok, "player should pass after calling greet()");
    }

    // 测试 2: 验证"防代刷"设计——别人帮玩家调用 greet(),玩家不应通关。
    // 这是核心教学测试:体现 greeter == _player 条件的必要性。
    // 如果只检查 isGreeted,这个测试会误通过——正是这个测试"逼"出了双条件设计。
    function test_OthersGreetDoesNotCompleteForPlayer() public {
        address instance = factory.createInstance(player);

        // 让"其他人"(非 player)去调用 greet()
        address otherUser = makeAddr("otherUser");
        vm.prank(otherUser);
        HelloMonad(instance).greet(); // isGreeted 变为 true,但 greeter == otherUser

        // 玩家提交通关:isGreeted 是 true,但 greeter(otherUser) != player,
        // validateInstance 应返回 false,玩家无法"蹭"别人的操作通关。
        bool ok = factory.validateInstance(payable(instance), player);
        assertFalse(ok, "player should NOT pass when someone else called greet()");
    }

    // 测试 3: 验证初始状态——刚创建的实例,什么都没做,validateInstance 应返回 false。
    // 这确保合约的初始状态是"未完成",防止存在"天然已通关"的漏洞。
    function test_InitiallyNotCompleted() public {
        // 创建实例,不做任何操作,直接验证
        address instance = factory.createInstance(player);

        // isGreeted 初始为 false,greeter 初始为 address(0) != player,
        // 两个条件都不满足,validateInstance 应返回 false。
        bool ok = factory.validateInstance(payable(instance), player);
        assertFalse(ok, "fresh instance should not be completed");
    }
}
