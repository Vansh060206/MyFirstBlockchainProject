// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";

contract FundMeTest is Test {

    FundMe fundMe;

    address public USER = makeAddr("user");
    uint256 constant SEND_VALUE = 1 ether;
    uint256 constant GAS_PRICE = 1 ;

    function setUp() external {

        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
    }

    function testDemo() public view {
        assertEq(fundMe.MINIMUM_USD(), 5e18);
    }

    function testowner() public view {
        assertEq(fundMe.getowner(), msg.sender);
    }

    function testVersion() public view {
        uint256 version = fundMe.getVersion();
        assertEq(version, 6);
    }

    function testfundfail() public {

        vm.expectRevert();

        fundMe.fund();
    }

    function testfundupdate() public {

        vm.deal(USER, 1 ether);

        vm.prank(USER);

        fundMe.fund{value: 1 ether}();
uint256 amountFunded =
    fundMe.getAddressToAmountFunded(USER);

        assertEq(amountFunded, 1 ether);
    }
    function testAddFunderToFunderArray() public{
        vm.deal(USER, 1 ether);
        vm.prank(USER);
        fundMe.fund{value:1 ether}();
        address funder = fundMe.getFunder(0);
        assertEq(funder,USER);
    }
    modifier funded(){
        vm.deal(USER, 1 ether);
        vm.prank(USER);
        fundMe.fund{value:SEND_VALUE}();
        _;
    }
    function testonlyOwnercanWtihdraw() public funded{
        
          
        vm.prank(USER);
        vm.expectRevert(); //next transaction should revert/fail
        fundMe.withdraw();
                  
    }
    function testWtihdrawwithSingleUser() public funded{
        //Arrange
        uint256 startingOwnerBalance = fundMe.getowner().balance;
        uint256 startingFundMeBalance = address(fundMe).balance;

        //Act
        uint256 gasStart = gasleft();
        vm.txGasPrice(GAS_PRICE);
        vm.prank(fundMe.getowner());
        fundMe.withdraw();
        uint256 gasEnd = gasleft();
        uint256 gasUsed = gasStart - gasEnd;
        uint256 txCost = gasUsed * GAS_PRICE;
        console.log("Gas Used", gasUsed);
        console.log("Transaction Cost", txCost);

         //Assert
        uint256 endingOwnerBalance = fundMe.getowner().balance;
        uint256 endingFundMeBalance = address(fundMe).balance;

        assertEq(endingFundMeBalance, 0);
        assertEq(startingFundMeBalance + startingOwnerBalance, endingOwnerBalance);
    }
    function testWithdrawWithMultipleFunders() public {
        //Arrange
       uint160 noofFunders=10;
        uint160 startindex = 1;
        for(uint160 i = startindex; i < noofFunders; i++){
            //prank each funder and fund the contract
            hoax(address(i), SEND_VALUE);
            fundMe.fund{value:SEND_VALUE}();
        }
        uint256 startownerbalance = fundMe.getowner().balance;
        uint256 startfundmebalance = address(fundMe).balance;
        //Act
        vm.prank(fundMe.getowner());
        fundMe.withdraw();
        vm.stopPrank();
        //Assert
        assert(address(fundMe).balance == 0);

      
        assert(startownerbalance + startfundmebalance == fundMe.getowner().balance);

    }
    function testWithdrawWithMultipleFunderscheaper() public {
        //Arrange
       uint160 noofFunders=10;
        uint160 startindex = 1;
        for(uint160 i = startindex; i < noofFunders; i++){
            //prank each funder and fund the contract
            hoax(address(i), SEND_VALUE);
            fundMe.fund{value:SEND_VALUE}();
        }
        uint256 startownerbalance = fundMe.getowner().balance;
        uint256 startfundmebalance = address(fundMe).balance;
        //Act
        vm.prank(fundMe.getowner());
        fundMe.cheaperwithdraw();
        vm.stopPrank();
        //Assert
        assert(address(fundMe).balance == 0);

      
        assert(startownerbalance + startfundmebalance == fundMe.getowner().balance);

    }
}