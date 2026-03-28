// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe,Withdraw} from "../../script/Interactions.s.sol";

contract FundMeIntegration is Test {

    FundMe fundme;

    address public USER = makeAddr("user");

    uint256 constant SEND_VALUE = 1 ether;
    uint256 constant START_BALANCE = 10 ether;

    function setUp() external {

        DeployFundMe deploy = new DeployFundMe();

        fundme = deploy.run();

        vm.deal(USER, START_BALANCE);
    }

    function testWithdrawScriptWorks() public {

    FundFundMe fundScript = new FundFundMe();
    fundScript.FundfundMe(address(fundme));

    Withdraw withdrawScript = new Withdraw();
    withdrawScript.WithdrawfundMe(address(fundme));

    assert(address(fundme).balance == 0);
}
}