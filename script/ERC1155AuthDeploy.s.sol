// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {ERC1155Auth} from "../src/ERC1155Auth.sol";
import {Roles} from "../src/Roles.sol";
import {console} from "forge-std/console.sol";

contract ERC1155AuthDeploy is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("DEPLOUER_KEY");
        vm.startBroadcast(deployerPrivateKey);
        ERC1155Auth keyToken = new ERC1155Auth();
        console.log("ERC1155Auth deployed at: ", address(keyToken));
        vm.stopBroadcast();
    }
}
