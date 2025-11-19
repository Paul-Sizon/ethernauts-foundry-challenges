// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

// TODO: Define the target contract interface
interface ITarget {
    // Add interface methods here
    function unlock(bytes16 _key) external;
    function locked() external view returns (bool);
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);

        // from:  cast storage $INSTANCE 5 --rpc-url $RPC_URL
        bytes16 key = 0x56ec450ca269cb63e6c4ce60284ce6b5;
        target.unlock(key);

        console2.log("Locked after unlock:", target.locked());



        tearDownBase();
    }
}



