// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "openzeppelin-contracts/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

/**
 * @title MiNFT
 * @dev NFT estandar ERC-721 basado en OpenZeppelin (implementacion auditada).
 */
contract MiNFT is ERC721, ERC721URIStorage, Ownable {
    uint256 private _proximoTokenId;

    constructor(string memory nombre_, string memory simbolo_)
        ERC721(nombre_, simbolo_)
        Ownable(msg.sender)
    {}

    /**
     * @notice Mintea un NFT nuevo hacia `para` con metadatos en `uri` (normalmente ipfs://...)
     * @dev Solo el dueno del contrato puede mintear. Retorna el tokenId creado.
     */
    function safeMint(address para, string memory uri) external onlyOwner returns (uint256) {
        uint256 tokenId = _proximoTokenId;
        _proximoTokenId++;

        _safeMint(para, tokenId);
        _setTokenURI(tokenId, uri);

        return tokenId;
    }

    /// @notice Total de NFTs minteados hasta ahora.
    function totalSupply() external view returns (uint256) {
        return _proximoTokenId;
    }

    // Overrides requeridos por herencia multiple (ERC721 + ERC721URIStorage)

    function tokenURI(uint256 tokenId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (string memory)
    {
        return super.tokenURI(tokenId);
    }

    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
