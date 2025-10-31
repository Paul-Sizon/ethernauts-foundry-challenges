// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";

abstract contract BaseLevelScript is Script {
    address internal INSTANCE;
    address internal PLAYER;

    function setUpBase() internal {
        // pull from env
        string memory inst = vm.envString("INSTANCE");
        INSTANCE = vm.parseAddress(inst);
        uint256 pk = vm.envUint("PRIVATE_KEY");
        PLAYER = vm.addr(pk);

        // broadcast as PLAYER
        vm.startBroadcast(pk);
    }

    function tearDownBase() internal {
        vm.stopBroadcast();
    }
}
