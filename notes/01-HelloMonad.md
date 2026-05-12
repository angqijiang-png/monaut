# Level 01: HelloMonad 学习笔记

## 关卡定位

HelloMonad 是 Monaut 平台的第一关,也是唯一一关没有漏洞的关卡。它不是来刁难你的——它的目的是让你把平台的完整玩法走一遍:从前端点击"创建实例",到在链上调用合约函数,再到点击"提交通关"。

如果说后面的关卡是一道道"找出这段代码里哪里有问题",这一关就是"先把考场的规矩摸清楚"。平台的通关机制本身也是一种合约设计,理解它是后续所有关卡的前提。

这一关你会学到:怎么和一个链上合约交互,什么是"关卡实例",为什么每个玩家有自己独立的合约,以及通关校验是怎么工作的。

---

## 真实漏洞映射

这关本身没有漏洞,但它的通关条件设计悄悄映射了一个真实的安全思想:**身份校验的必要性**。

`validateInstance` 要求 `greeter == _player`——光是调用过 `greet()` 还不够,调用者必须是提交通关的那个人。这个设计看起来很朴素,但它映射的是 Solidity 里一个经典的陷阱:**tx.origin vs msg.sender**。

在真实的钓鱼攻击中,恶意合约 A 诱导用户 B 调用它,然后 A 再去调用受害合约 C。受害合约 C 如果用 `tx.origin` 做身份校验,会认为是 B 发起的操作(因为 `tx.origin` 总是交易的最初发起者),从而被欺骗。如果改用 `msg.sender`,则看到的是 A(直接调用者),身份不对,操作被拒。

HelloMonad 的 `greeter == _player` 是一个最小化的"msg.sender 身份绑定"示范:谁真正发送了那笔交易,谁才能通关。后续关卡(03-钓鱼合约方向)会在这个概念上继续深挖,到时候回头看这一关会很有感触。

---

## 合约结构详解

### `HelloMonad.sol`

```solidity
bool public isGreeted;
```
布尔型状态变量,记录合约是否被打过招呼。默认值 `false`。`public` 修饰让 Solidity 自动生成一个 `isGreeted()` getter 函数,外部任何人(包括工厂合约的 `validateInstance`)都可以读取,无需单独写 getter。

```solidity
address public greeter;
```
地址型状态变量,记录最后一次调用 `greet()` 的账户地址。默认值 `address(0)`(零地址)。`public` 同样自动生成 getter。这个变量是"身份校验"的核心——通关校验时会比对它和玩家地址。

```solidity
function greet() external { ... }
```
玩家的通关动作。`external` 表示只能从合约外部调用(比内部调用更省 gas,语义上也更准确)。函数没有任何权限检查,任何人都能调用——这是刻意设计的,为了引出"光 isGreeted 不够用"的教学场景。函数体只做两件事:把 `isGreeted` 置为 true,把 `greeter` 记为 `msg.sender`。

### `HelloMonadFactory.sol`

工厂合约继承 `LevelFactory` 抽象基类,实现两个接口函数。

**`createInstance(address _player)`**

为玩家在链上部署一个全新的 `HelloMonad` 合约实例,返回其地址。`_player` 参数在这一关没有用到(HelloMonad 不需要记录玩家地址),但接口签名要保留。`payable` 是基类要求的,部分关卡需要向实例注入初始 ETH。

每次调用 `new HelloMonad()` 都会在不同的合约地址上创建一个新合约。玩家各自拥有独立实例,互不影响——你的 `isGreeted` 改变不会影响别人的。

**`validateInstance(address payable _instance, address _player)`**

读取实例的状态,判断玩家是否完成。把 `_instance` 地址强转为 `HelloMonad` 类型后,直接读取 `isGreeted()` 和 `greeter()` 两个 getter,比对是否同时满足通关条件。

---

## Factory 通关判定详解

```solidity
return instance.isGreeted() && instance.greeter() == _player;
```

**条件 1:`instance.isGreeted() == true`**

最基础的完成标志:合约必须被打过招呼。如果玩家根本没有调用 `greet()`,这个条件就直接 false,不用再看第二个。

**条件 2:`instance.greeter() == _player`**

身份绑定:打招呼的人必须是提交通关的玩家本人。这个条件防止以下两种情况:

1. **代刷**:Alice 帮 Bob 的实例调用了 `greet()`。`isGreeted` 变成 true,但 `greeter` 是 Alice 的地址,`_player` 是 Bob 的地址,不等,Bob 无法通关。
2. **重放**:同一个玩家有多个实例时,实例 A 被打过招呼,不意味着实例 B 也通关。(实际上 Monaut 不允许同一工厂创建多个实例,但这个条件在逻辑上也是对的。)

两个条件用 `&&` 短路求值:如果 `isGreeted` 是 false,后面不会再读取 `greeter`,节省一次 SLOAD 的 gas。

---

## 玩家通关流程

1. **创建实例**:在前端点击关卡页面的"Create Instance"按钮。前端调用 `Monaut.createLevelInstance(factoryAddress)`,Registry 合约再调用 `HelloMonadFactory.createInstance(playerAddress)`,一个新的 `HelloMonad` 合约被部署到链上,其地址被记录在 `Monaut.instanceToFactory` 映射中,同时通过事件返回给前端显示。

2. **调用 greet()**:前端会显示你的实例合约地址。你可以直接在前端界面点击"greet"按钮,或者用 cast/ethers.js 手动发送一笔交易到实例地址,调用 `greet()` 函数。这笔交易的发送者(你的钱包地址)会被记录为 `greeter`。

3. **提交通关**:在前端点击"Submit Instance"。前端调用 `Monaut.submitLevelInstance(instanceAddress)`。Registry 合约调用 `HelloMonadFactory.validateInstance(instanceAddress, playerAddress)`,工厂读取 `isGreeted`(true)和 `greeter`(你的地址),两个条件都满足,返回 true。Registry 把 `hasCompleted[你的地址][工厂地址]` 置为 true,`playerCompletionCount` 加一,第一关完成。

---

## 防御模式

从开发者视角,这一关能教给你什么?

**状态变量 public 还是 private?**

`isGreeted` 和 `greeter` 都是 `public` 的,任何人都能读取。这在这一关是正确的设计——工厂需要读取它们来验证通关。但在真实合约里,并非所有状态都应该暴露:私钥、随机数种子、内部会计数据如果设为 public,可能被攻击者利用。原则是:**只把需要被外部读取的状态设为 public,其余默认 private 或 internal**。

**身份校验的最小可行实现**

`greeter == _player` 是一种最简单的"操作者绑定"模式:某个操作的结果和操作者绑定在一起,后续校验时比对两者。真实合约中类似的模式比如:

- ERC-20 的 `allowance[owner][spender]`:授权与授权人绑定
- Ownable 的 `owner`:特权操作与 owner 地址绑定
- 订单簿合约的 `orders[orderId].maker`:订单与创建者绑定

当你需要"确保某个操作是特定身份发起的",最可靠的方式是**在操作发生时用 msg.sender 记录身份,在校验时比对记录值**,而不是在校验时再去链下查询谁发了交易(那会引入中心化依赖)。

---

## agent-pay 自查

agent-pay 是一个 AI Agent 的支付代理系统。对应到这关的教学点:**有没有场景需要验证"操作者身份"?当前实现是否到位?**

agent-pay 中需要身份校验的典型场景:

1. **付款授权**:谁有权发起一笔从某账户的扣款?如果任意调用者都能触发扣款(类似任何人都能调 `greet()`),那就是漏洞。关键是:扣款逻辑是否检查了 `msg.sender` 是合法的授权方,还是只检查了"付款标志"(类似只检查 `isGreeted`)。

2. **Agent 身份绑定**:如果每个 Agent 有自己的支付额度或 Session,Agent A 的支付请求不应该能用 Agent B 的额度。类似 `greeter == _player`,需要把每笔操作和发起者绑定,并在结算时比对。

3. **回调校验**:如果 agent-pay 有链上回调(如支付确认),回调的来源必须是可信合约,不能是任意地址。这比 HelloMonad 更复杂,涉及到 `msg.sender` 是否是预期的支付合约地址。

自查建议:翻一下 agent-pay 里处理"扣款"或"确认"的核心函数,检查每个 `require` 或 `if` 的身份判断条件:它比对的是 `msg.sender`,还是某个可被外部传入、可被伪造的参数?如果是后者,那就值得重点审查。
