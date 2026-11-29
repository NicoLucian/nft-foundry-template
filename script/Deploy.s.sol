// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {MiNFT} from "../src/MiNFT.sol";

/**
 * Uso (ejemplo Sepolia):
 *   source .env
 *   forge script script/Deploy.s.sol \
 *     --rpc-url $RPC_URL_SEPOLIA \
 *     --broadcast --verify
 */
contract Deploy is Script {
    function run() external returns (MiNFT nft) {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        string memory nombre = vm.envString("NFT_NAME");
        string memory simbolo = vm.envString("NFT_SYMBOL");

        vm.startBroadcast(deployerKey);
        nft = new MiNFT(nombre, simbolo);
        vm.stopBroadcast();

        console.log("=====================================");
        console.log("MiNFT desplegado en:", address(nft));
        console.log("Dueno:", nft.owner());
        console.log("Guardar como CONTRACT_ADDRESS en tu .env");
    }
}
