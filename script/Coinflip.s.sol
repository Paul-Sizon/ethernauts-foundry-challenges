// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "../BaseLevel.s.sol";
import "forge-std/Script.sol";

interface ICoinFlip {
    function consecutiveWins() external view returns (uint256);
    function flip(bool _guess) external returns (bool);
}

contract CoinFlipScript is BaseLevelScript {
    // 2^255
    uint256 constant FACTOR =
        57896044618658097711785492504343953926634992332820282019728792003956564819968;

    function run() external {
        setUpBase();

        ICoinFlip target = ICoinFlip(INSTANCE);

        // --- READ: last block hash (block.number - 1) ---
        // Foundry Script runs off-chain; we can't directly use blockhash(N) for past blocks.
        // Instead we rely on RPC to get the *current* latest block hash via vm.getBlockHash().
        // NOTE: vm.getBlockHash(bn) works for recent blocks when using --rpc-url.
        uint256 bn = block.number; // the block at which the script call is constructed on RPC
        bytes32 prevHash = vm.getBlockHash(bn - 1);
        uint256 blockValue = uint256(prevHash);

        bool side = (blockValue / FACTOR) == 1;

        // --- WRITE: call the level function with predicted side ---
        bool ok = target.flip(side);
        console2.log("flip(side):", ok);

        uint256 wins = target.consecutiveWins();
        console2.log("consecutiveWins:", wins);

        tearDownBase();
    }
}
