// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;

import "forge-std/Script.sol";
import "../src/Wallet.sol";

contract DeployWallet is Script {
    function run() public {
        uint256 deployerPrivateKey = vm.envUint("private_key");
        vm.startBroadcast(deployerPrivateKey);

        new Wallet();
        vm.stopBroadcast();
    }
}
