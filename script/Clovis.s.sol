// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Clovis} from "../src/Clovis.sol";

contract ClovisScript is Script {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);

        vm.startBroadcast(deployerPrivateKey);

        // Deploy Clovis token with the following parameters:
        // - Name: "Yei Finance"
        // - Symbol: "CLO"
        // - Decimals: 18
        // - Initial Supply: 1,000,000,000 tokens
        // - Owner: deployer address
        Clovis token = new Clovis(
            "Yei Finance",
            "CLO",
            18,
            1000000000 * 10 ** 18, // 1B tokens with 18 decimals
            deployer
        );

        console.log("Clovis Token deployed at:", address(token));
        console.log("Token Name:", token.name());
        console.log("Token Symbol:", token.symbol());
        console.log("Token Decimals:", token.decimals());
        console.log("Total Supply:", token.totalSupply());
        console.log("Owner:", token.owner());

        vm.stopBroadcast();
    }
}
