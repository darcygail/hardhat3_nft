// contracts/MyNFT.sol
// one image, multiple copies, each copy has a unique tokenId
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
contract BasicNFT is ERC721 {
    uint256 private s_tokenId = 0;
    string private s_tokenURI;
    constructor() ERC721("BasicNFT", "BNFT") {
        s_tokenURI = "ipfs://QmabU3oFvsf3gPwVtVJKEPuktTH2v7iR6JD9CVMVTBCaKJ";
    }
    function mint(address to) public {
        _mint(to, s_tokenId);
        s_tokenId++;
    }

    function tokenURI(uint256 /*tokenId*/) public view override returns (string memory) {
        return s_tokenURI;
    }

}