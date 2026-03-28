// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {MockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";
import {Script} from "forge-std/Script.sol";


contract HelperConfig is Script {

    struct NetworkConfig {
        address priceFeed;
    }

    NetworkConfig public networkConfig;

    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_PRICE = 2000e8;

    constructor() {

        if (block.chainid == 11155111) {
            networkConfig = getSepoliaEthConfig();

        } else if (block.chainid == 1) {
            networkConfig = getMainnetEthConfig();

        } else {
            networkConfig = getAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig()
        public
        pure
        returns (NetworkConfig memory)
    {

        return NetworkConfig({
            priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
    }

    function getMainnetEthConfig()
        public
        pure
        returns (NetworkConfig memory)
    {

        return NetworkConfig({
            priceFeed: 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419
        });
    }

    function getAnvilEthConfig()
        public
        returns (NetworkConfig memory)
    {

        if (networkConfig.priceFeed != address(0)) {
            return networkConfig;
        }

        vm.startBroadcast();

        MockV3Aggregator mockPriceFeed =
            new MockV3Aggregator(DECIMALS, INITIAL_PRICE);

        vm.stopBroadcast();

        return NetworkConfig({
            priceFeed: address(mockPriceFeed)
        });
    }
}