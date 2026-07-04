//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "../lib/forge-std/src/Script.sol";
import {DevOpsTools} from "../lib/foundry-devops/src/DevOpsTools.sol";
import {BasicNft} from "../src/BasicNft.sol";


contract MintBasicNft is Script {
    string public constant CSC_URI =
        "ipfs://QmSeuPVx89XhSan5VYJK49gXN7LNWGkrfSCjN9D5NKy4xq";

    function run() external {
        address contractAddress = vm.envAddress("CONTRACT_ADDRESS");
        if (contractAddress == address(0)) {
            contractAddress = DevOpsTools.get_most_recent_deployment("BasicNft", block.chainid);
        }

        mintNftOnContract(contractAddress);
    }

    function mintNftOnContract(address contractAddress) public {
        vm.startBroadcast();
        BasicNft(contractAddress).mintNft(CSC_URI);
        vm.stopBroadcast();
    }


}