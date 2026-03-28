// SPDX-License-Identifier: MIT
// fund script

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import "forge-std/console.sol";

contract FundFundMe is Script {

    uint256 constant SEND_VALUE = 1 ether;

    function FundfundMe(address mostRecentlyDeployed) public {

        vm.startBroadcast();

        FundMe(payable(mostRecentlyDeployed)).fund{value: SEND_VALUE}();

        vm.stopBroadcast();

        console.log("Funded with", SEND_VALUE);
    }

    function run() external {

        address mostRecentlyDeployed =
            DevOpsTools.get_most_recent_deployment(
                "FundMe",
                block.chainid
            );

        FundfundMe(mostRecentlyDeployed);
    }
}

contract Withdraw is Script{
     uint256 constant SEND_VALUE = 1 ether;

     function WithdrawfundMe(address mostRecentlyDeployed) public {
        vm.startBroadcast();

       

        FundMe(payable(mostRecentlyDeployed)).withdraw();
        vm.stopBroadcast();

        
    }

    function run() external {

        address mostRecentlyDeployed =
            DevOpsTools.get_most_recent_deployment(
                "FundMe",
                block.chainid
            );
            vm.startBroadcast();

        WithdrawfundMe(mostRecentlyDeployed);
        vm.stopBroadcast();
    }

}