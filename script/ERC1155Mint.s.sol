// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {ERC1155Auth} from "../src/ERC1155Auth.sol";
import {Roles} from "../src/Roles.sol";
import {console} from "forge-std/console.sol";

contract ERC1155Mint is Script {
    function run(address _to, uint256 _amount, string memory _tokenUri) external {
        uint256 minterPrivateKey = vm.envUint("MINTER_KEY");
        vm.startBroadcast(minterPrivateKey);

        address contractAddress = vm.envAddress("CONTRACT_ADDRESS");

        ERC1155Auth keyToken = ERC1155Auth(contractAddress);
        keyToken.mint(_to, _amount, _tokenUri);
        console.log("Minted tokens for: ", _to);
        vm.stopBroadcast();
    }
}
