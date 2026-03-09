// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract CustomWETH is ERC20 {
    constructor() ERC20("CustomWETH", "CWETH") {
    }

    function mint() external payable {
        require(msg.value > 0, "WETH: Insufficient value");
        _mint(msg.sender, msg.value);
    }

    function burn(uint256 amount) external {
        require(amount > 0, "WETH: Insufficient value");

        _burn(msg.sender, amount);
        
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "WETH: ETH transfer failed");
    }

    // getter for user reserves is "balanceOf"
}
