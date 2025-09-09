// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Clovis} from "../src/Clovis.sol";

contract ClovisTest is Test {
    Clovis public token;
    address public owner;
    address public user1;
    address public user2;

    string constant TOKEN_NAME = "Clovis Token";
    string constant TOKEN_SYMBOL = "CLOVIS";
    uint8 constant TOKEN_DECIMALS = 18;
    uint256 constant INITIAL_SUPPLY = 1000000 * 10 ** TOKEN_DECIMALS; // 1M tokens

    function setUp() public {
        owner = makeAddr("owner");
        user1 = makeAddr("user1");
        user2 = makeAddr("user2");

        vm.prank(owner);
        token = new Clovis(TOKEN_NAME, TOKEN_SYMBOL, TOKEN_DECIMALS, INITIAL_SUPPLY, owner);
    }

    function test_InitialState() public view {
        assertEq(token.name(), TOKEN_NAME);
        assertEq(token.symbol(), TOKEN_SYMBOL);
        assertEq(token.decimals(), TOKEN_DECIMALS);
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY);
        assertEq(token.owner(), owner);
    }

    function test_Transfer() public {
        uint256 transferAmount = 1000 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.transfer(user1, transferAmount);

        assertEq(token.balanceOf(user1), transferAmount);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - transferAmount);
    }

    function test_Approve() public {
        uint256 approveAmount = 500 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.approve(user1, approveAmount);

        assertEq(token.allowance(owner, user1), approveAmount);
    }

    function test_TransferFrom() public {
        uint256 approveAmount = 500 * 10 ** TOKEN_DECIMALS;
        uint256 transferAmount = 300 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.approve(user1, approveAmount);

        vm.prank(user1);
        token.transferFrom(owner, user2, transferAmount);

        assertEq(token.balanceOf(user2), transferAmount);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - transferAmount);
        assertEq(token.allowance(owner, user1), approveAmount - transferAmount);
    }

    function test_Mint() public {
        uint256 mintAmount = 1000 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.mint(user1, mintAmount);

        assertEq(token.balanceOf(user1), mintAmount);
        assertEq(token.totalSupply(), INITIAL_SUPPLY + mintAmount);
    }

    function test_MintOnlyOwner() public {
        uint256 mintAmount = 1000 * 10 ** TOKEN_DECIMALS;

        vm.prank(user1);
        vm.expectRevert();
        token.mint(user2, mintAmount);
    }

    function test_Burn() public {
        uint256 burnAmount = 1000 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.burn(burnAmount);

        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - burnAmount);
        assertEq(token.totalSupply(), INITIAL_SUPPLY - burnAmount);
    }

    function test_BurnFrom() public {
        uint256 approveAmount = 500 * 10 ** TOKEN_DECIMALS;
        uint256 burnAmount = 300 * 10 ** TOKEN_DECIMALS;

        vm.prank(owner);
        token.approve(user1, approveAmount);

        vm.prank(user1);
        token.burnFrom(owner, burnAmount);

        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - burnAmount);
        assertEq(token.totalSupply(), INITIAL_SUPPLY - burnAmount);
        assertEq(token.allowance(owner, user1), approveAmount - burnAmount);
    }

    function test_OwnershipTransfer() public {
        vm.prank(owner);
        token.transferOwnership(user1);

        assertEq(token.owner(), user1);
    }

    function test_Permit() public {
        uint256 privateKey = 0x1234;
        address signer = vm.addr(privateKey);
        uint256 amount = 1000 * 10 ** TOKEN_DECIMALS;

        // First give signer some tokens
        vm.prank(owner);
        token.transfer(signer, amount);

        uint256 nonce = token.nonces(signer);
        uint256 deadline = block.timestamp + 1 hours;

        bytes32 structHash = keccak256(
            abi.encode(
                keccak256("Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)"),
                signer,
                user1,
                amount,
                nonce,
                deadline
            )
        );

        bytes32 hash = keccak256(abi.encodePacked("\x19\x01", token.DOMAIN_SEPARATOR(), structHash));

        (uint8 v, bytes32 r, bytes32 s) = vm.sign(privateKey, hash);

        token.permit(signer, user1, amount, deadline, v, r, s);

        assertEq(token.allowance(signer, user1), amount);
        assertEq(token.nonces(signer), nonce + 1);
    }

    function test_RevertInsufficientBalance() public {
        uint256 transferAmount = INITIAL_SUPPLY + 1;

        vm.prank(owner);
        vm.expectRevert();
        token.transfer(user1, transferAmount);
    }

    function test_RevertInsufficientAllowance() public {
        uint256 transferAmount = 1000 * 10 ** TOKEN_DECIMALS;

        vm.prank(user1);
        vm.expectRevert();
        token.transferFrom(owner, user2, transferAmount);
    }
}
