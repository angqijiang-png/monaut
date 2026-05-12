// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 这是 Monaut 平台的第一关:HelloMonad。
// 这一关没有漏洞——它是一个教学关卡,目的是让玩家熟悉平台的完整玩法:
//   createInstance → 调用合约函数 → submitLevelInstance 通关。

contract HelloMonad {
    // isGreeted: 记录合约是否被打过招呼。
    // 初始值 false,只有玩家调用 greet() 后才变为 true。
    // public 让外部(包括 Factory 的 validateInstance)可以直接读取,
    // 省去写 getter 函数的冗余代码。
    bool public isGreeted;

    // greeter: 记录最后一次调用 greet() 的地址。
    // 这是"身份校验"的关键状态:validateInstance 会比对
    // greeter == _player,确保是玩家本人调用,而不是代刷。
    address public greeter;

    // greet(): 玩家的通关动作。
    // 不加任何权限修饰——任何人都能调用,体现"开放的招呼"语义。
    // 把 isGreeted 置 true,把 greeter 记为调用者地址,
    // 这两步共同构成 validateInstance 的通关条件。
    function greet() external {
        isGreeted = true;   // 标记已被打过招呼
        greeter = msg.sender; // 记录是谁打的招呼
    }
}
