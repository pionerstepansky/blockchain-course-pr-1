// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {CustomWETH} from "../src/CustomWETH.sol";

contract CustomWETHTest is Test {
    CustomWETH public weth;
    address public user = address(0x1);
    uint256 public constant INITIAL_BALANCE = 100 ether;

    function setUp() public {
        weth = new CustomWETH();
        vm.deal(user, INITIAL_BALANCE);
    }

    function test_mint_and_burn() public {
        vm.startPrank(user);
        
        uint256 mint_value = 5 ether;
        uint256 burn_value = 2 ether;
        uint256 balanceBefore = user.balance;
        
        weth.mint{value: mint_value}();
        assertEq(weth.balanceOf(user), mint_value);     
        assertEq(address(weth).balance, mint_value);

        weth.burn(burn_value);
        assertEq(weth.balanceOf(user),  mint_value - burn_value);
        assertEq(user.balance, balanceBefore - mint_value + burn_value);
        
        vm.stopPrank();
    }
}
