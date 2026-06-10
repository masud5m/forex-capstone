// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/ForexEngine.sol";

contract DeployForex is Script {
    function run() external {
        vm.startBroadcast();

        new ForexEngine();

        vm.stopBroadcast();
    }
}
