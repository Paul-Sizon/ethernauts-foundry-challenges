// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

// TODO: Define the target contract interface
interface ITarget {
    // Add interface methods here
    function unlock(bytes32 _password) external;
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);

        // TODO: Implement your attack/solution here
        bytes32 password = 0x412076657279207374726f6e67207365637265742070617373776f7264203a29;
        target.unlock(password);

        tearDownBase();
    }
}



