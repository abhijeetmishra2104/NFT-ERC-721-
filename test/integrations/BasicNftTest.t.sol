//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "../../lib/forge-std/src/Test.sol";
import {DeployBasicNft} from "../../script/DeployBasicNft.s.sol";
import {BasicNft} from "../../src/BasicNft.sol";


contract BasicNftTest is Test{
    DeployBasicNft public deployer;
    BasicNft public basicNft;

    string public constant CSC_URI =
        "ipfs://QmRNLmiE6C7DBthREtsxiWhE8uPnapYvUQ6JqNWJDj6Z6g";
    address public constant USER = address(1);

    function setUp() public{
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() public view {
        string memory expectedName = "Cosmic Shiba Club #0421";
        string memory actualName = basicNft.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));
    }

    function testCanMintAndHaveABalance() public {
        vm.prank(USER);
        basicNft.mintNft(CSC_URI);

        assert(basicNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(CSC_URI)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}