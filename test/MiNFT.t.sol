// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";
import {MiNFT} from "../src/MiNFT.sol";

contract MiNFTTest is Test {
    MiNFT internal nft;
    address internal dueno = makeAddr("dueno");
    address internal usuario = makeAddr("usuario");

    string internal constant URI_1 = "ipfs://bafybeie/ejemplo/1.json";

    function setUp() public {
        vm.prank(dueno);
        nft = new MiNFT("Coleccion Test", "TEST");
    }

    function test_MintAsignaDuenoYUri() public {
        vm.prank(dueno);
        uint256 tokenId = nft.safeMint(usuario, URI_1);

        assertEq(nft.ownerOf(tokenId), usuario);
        assertEq(nft.tokenURI(tokenId), URI_1);
        assertEq(nft.totalSupply(), 1);
    }

    function test_RevertSiMintNoEsDueno() public {
        vm.prank(usuario);
        vm.expectRevert(
            abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, usuario)
        );
        nft.safeMint(usuario, URI_1);
    }

    function test_TokenIdsConsecutivos() public {
        vm.startPrank(dueno);
        nft.safeMint(usuario, URI_1);
        uint256 segundo = nft.safeMint(usuario, URI_1);
        vm.stopPrank();

        assertEq(segundo, 1);
        assertEq(nft.totalSupply(), 2);
    }
}
