// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {QMSWall} from "../src/QMSWall.sol";

interface Vm {
    function warp(uint256 newTimestamp) external;
    function prank(address msgSender) external;
    function expectRevert(bytes4 revertData) external;
}

contract QMSWallTest {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    QMSWall wall;
    address alice = address(0xA11CE);
    address bob = address(0xB0B);

    function setUp() public {
        wall = new QMSWall();
        vm.warp(20000 days);
    }

    function testFirstGm() public {
        vm.prank(alice);
        wall.gm("gm liteforge");
        require(wall.totalGms() == 1, "totalGms");
        require(wall.totalUsers() == 1, "totalUsers");
        (, uint256 streak, uint256 count) = wall.statsOf(alice);
        require(streak == 1 && count == 1, "stats");
        require(wall.hasGmedToday(alice), "hasGmedToday");
    }

    function testCannotGmTwiceSameDay() public {
        vm.prank(alice);
        wall.gm("gm");
        vm.prank(alice);
        vm.expectRevert(QMSWall.AlreadyGmedToday.selector);
        wall.gm("gm again");
    }

    function testStreakGrowsAndResets() public {
        vm.prank(alice);
        wall.gm("day 1");
        vm.warp(20001 days);
        vm.prank(alice);
        wall.gm("day 2");
        (, uint256 streak,) = wall.statsOf(alice);
        require(streak == 2, "streak 2");
        vm.warp(20005 days);
        vm.prank(alice);
        wall.gm("back again");
        (, streak,) = wall.statsOf(alice);
        require(streak == 1, "streak reset");
    }

    function testSecondUser() public {
        vm.prank(alice);
        wall.gm("gm");
        vm.prank(bob);
        wall.gm("gm too");
        require(wall.totalUsers() == 2, "two users");
        require(wall.totalGms() == 2, "two gms");
    }
}
