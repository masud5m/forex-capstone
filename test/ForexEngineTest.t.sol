// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/ForexEngine.sol";

contract ForexEngineTest is Test {
    ForexEngine forex;

    function setUp() public {
        forex = new ForexEngine();
    }

    function testInitialRate() public {
        uint256 rate = forex.getRate("USD/NGN");
        assertEq(rate, 1500);
    }

    function testUpdateRate() public {
        forex.updateRate("USD/NGN", 1600);

        uint256 rate = forex.getRate("USD/NGN");
        assertEq(rate, 1600);
    }

    function testTrade() public {
        uint256 result = forex.trade("USD/NGN", 10);

        assertEq(result, 15000);
    }

    function testUnsupportedPair() public {
        vm.expectRevert("Pair not supported");
        forex.trade("JPY/NGN", 10);
    }
    function testOnlyOwnerCanUpdateRate() public {
    address attacker = address(1);

    vm.prank(attacker);
    vm.expectRevert("Not owner");

    forex.updateRate("USD/NGN", 2000);
}
}
