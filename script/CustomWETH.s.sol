// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {CustomWETH} from "../src/CustomWETH.sol";

contract DeployCustomWETHScript is Script {
    function run() external returns (CustomWETH weth) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        // Если хочешь 1000 полных токенов при 18 decimals:

        vm.startBroadcast(deployerPrivateKey);
        weth = new CustomWETH();
        vm.stopBroadcast();

        console.log("CustomWETH deployed at:", address(weth));
    }
}