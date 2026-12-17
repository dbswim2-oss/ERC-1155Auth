// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {ERC1155Auth} from "../src/ERC1155Auth.sol";
import {Roles} from "../src/Roles.sol";
import {console} from "forge-std/console.sol";

contract ERC1155GrandMinterRole is Script {
    function run(address _to) external {
        uint256 deployPrivateKey = vm.envUint("DEPLOUER_KEY");
        vm.startBroadcast(deployPrivateKey);

        address contractAddress = vm.envAddress("CONTRACT_ADDRESS");

        ERC1155Auth keyToken = ERC1155Auth(contractAddress);
        keyToken.grantRole(Roles.MINTER_ROLE, _to);
        console.log("Granted MINTER_ROLE to: ", _to);
        vm.stopBroadcast();
    }
}
