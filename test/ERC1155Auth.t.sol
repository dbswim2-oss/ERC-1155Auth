// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Test} from "forge-std/Test.sol";
import {console} from "forge-std/console.sol";
import {ERC1155Auth} from "../src/ERC1155Auth.sol";
import {Roles} from "../src/Roles.sol";

contract ERC1155AuthTest is Test {
    ERC1155Auth public keyToken;

    address public admin = address(0x1);
    address public manager = address(0x2);
    address public minter = address(0x3);
    address public user1 = address(0x4);
    address public user2 = address(0x5);

    function setUp() public {
        vm.startPrank(admin);
        keyToken = new ERC1155Auth();
        keyToken.grantRole(Roles.MINTER_ROLE, minter);
        keyToken.grantRole(Roles.MANAGER_ROLE, manager);
        vm.stopPrank();
    }

    function test_Deployment() public view {
        assert(address(keyToken) != address(0));

        assertTrue(keyToken.hasRole(keyToken.DEFAULT_ADMIN_ROLE(), admin));
        assertTrue(keyToken.hasRole(Roles.MINTER_ROLE, minter));
        assertTrue(keyToken.hasRole(Roles.MANAGER_ROLE, manager));

        console.log("ERC1155Auth: ", address(keyToken));
    }

    function test_Mint() public {
        vm.startPrank(minter);
        keyToken.mint(user1, 1, "https://example.com/token/1");
        assertEq(keyToken.balanceOf(user1, 0), 1);
        vm.stopPrank();

        assertTrue(keyToken.hasToken(user1, 0));
        assertEq(keyToken.balanceOf(user1, 0), 1);
        assertEq(keyToken.uri(0), "https://example.com/token/1");
    }

    function test_UpdateTokenUri() public {
        vm.startPrank(minter);
        keyToken.mint(user1, 1, "https://example.com/token/1");
        vm.stopPrank();

        vm.startPrank(manager);
        keyToken.updateTokenUri(0, "https://example.com/token/1-updated");
        vm.stopPrank();

        assertEq(keyToken.uri(0), "https://example.com/token/1-updated");
    }

    function test_UserHasToken() public {
        vm.startPrank(minter);
        keyToken.mint(user1, 1, "https://example.com/token/1");
        vm.stopPrank();

        assertTrue(keyToken.hasToken(user1, 0));
        assertFalse(keyToken.hasToken(user2, 0));
    }
}
