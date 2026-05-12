// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {LevelFactory} from "../../core/LevelFactory.sol";
import {HelloMonad} from "./HelloMonad.sol";

// HelloMonadFactory 是 Monaut 平台的关卡工厂合约。
// 它继承抽象基类 LevelFactory,必须实现两个方法:
//   createInstance  — 为每位玩家部署一个全新的关卡实例
//   validateInstance — 判断玩家是否完成了这一关
//
// 为什么要工厂模式?
//   每位玩家操作的是自己独立的合约实例,互不干扰。
//   工厂统一负责"生产"和"验收",Registry(Monaut.sol)只和工厂打交道。
contract HelloMonadFactory is LevelFactory {
    // createInstance: 为玩家部署一个新的 HelloMonad 实例并返回其地址。
    // _player 参数由 Monaut.sol 传入,这里不需要用到(无初始化逻辑),
    // 但保留参数签名以符合基类接口约定。
    // payable 是基类接口要求的——有些关卡需要向实例注入初始 ETH,
    // HelloMonad 不需要,所以不转发 msg.value(多余的 ETH 会留在工厂,
    // 实际上 Monaut.sol 不会多发,这里只是保持接口统一)。
    function createInstance(address /* _player */) external payable override returns (address) {
        // new HelloMonad() 在链上部署一个全新合约。
        // 每次调用都产生不同地址,保证玩家实例相互隔离。
        HelloMonad instance = new HelloMonad();
        return address(instance); // 把实例地址返回给 Monaut.sol 进行记录
    }

    // validateInstance: 判断玩家是否真正完成了这一关。
    //
    // ── 为什么需要两个条件? ──────────────────────────────────────────────
    // 条件 1: instance.isGreeted() == true
    //   最基本的完成标志:确认 greet() 被调用过。
    //
    // 条件 2: instance.greeter() == _player
    //   防止"代刷"攻击:如果只检查 isGreeted,任何第三方帮玩家调用
    //   greet() 后,玩家就能通关,这破坏了平台的教学意义。
    //   greeter == _player 确保是玩家本人发起了那笔交易。
    //
    //   这个设计映射了真实合约里的"身份校验"思想:
    //   在 DeFi 合约中,操作者必须是特定身份(如 tx.origin / msg.sender
    //   的区别),钓鱼合约正是利用身份混淆来欺骗受害者。
    //   此关作为教学铺垫,为后续 tx.origin vs msg.sender 关卡埋下伏笔。
    // ────────────────────────────────────────────────────────────────────
    function validateInstance(address payable _instance, address _player)
        external
        override
        returns (bool)
    {
        // 把地址转型为 HelloMonad,以便直接调用其 public 状态变量 getter。
        HelloMonad instance = HelloMonad(_instance);

        // 两个条件必须同时满足才算通关:
        //   1. 合约被打过招呼
        //   2. 打招呼的人就是提交通关的玩家本人
        return instance.isGreeted() && instance.greeter() == _player;
    }
}
