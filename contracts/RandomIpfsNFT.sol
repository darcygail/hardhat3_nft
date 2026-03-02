// contracts/RandomIpfsNFT.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract RandomIpfsNFT is ERC721URIStorage, Ownable {
    uint256 private constant MaxChance = 100;
    enum Breed {
        PUG,
        SHIBA_INU,
        ST_BERNARD
    }
    string[] internal s_dogTokenUris;
    uint256 private s_tokenId = 0;
    uint256 private immutable i_mintFee;

    // ERRORS
    error RandomIpfsNFT__RangeOutOfBounds();
    error RandomIpfsNFT__WithdrawFailed();
    error RandomIpfsNFT__NotEnoughMintFee();

    // EVENTS
    event NftMinted(uint256 tokenId, address minter, string tokenUri);

    constructor(
        uint256 mintFee,
        string[] memory dogUris
    ) ERC721("RandomIpfsNFT", "RINFT") Ownable(msg.sender) {
        s_dogTokenUris = dogUris;
        i_mintFee = mintFee;
    }

    // Only the contract owner can withdraw the accumulated minting fees
    function withdraw() public onlyOwner {
        uint256 amount = address(this).balance;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        if (!success) {
            revert RandomIpfsNFT__WithdrawFailed();
        }
    }

    // Users have to pay to mint an NFT, the fee goes to the contract owner
    function requestNFT(address to) public payable {
        if (msg.value < i_mintFee) {
            revert RandomIpfsNFT__NotEnoughMintFee();
        }

        Breed breed = _getBreedFromModdedRng();
        string memory tokenUri = s_dogTokenUris[uint256(breed)];

        _mint(to, s_tokenId);
        _setTokenURI(s_tokenId, tokenUri);
        emit NftMinted(s_tokenId, to, tokenUri);
        s_tokenId++;
    }

    function _getBreedFromModdedRng() public view returns (Breed) {
        uint256 moddedRng = _getRandomNumber();
        uint256[3] memory chanceArray = _getChanceArray();

        for (uint256 i = 0; i < chanceArray.length; i++) {
            if (moddedRng < chanceArray[i]) {
                return Breed(i);
            }
        }
        revert RandomIpfsNFT__RangeOutOfBounds();
    }

    function _getChanceArray() public pure returns (uint256[3] memory) {
        return [uint256(10), uint256(40), uint256(MaxChance)];
    }

    // this is a pseudo random number generator, not suitable for production use
    function _getRandomNumber() public view returns (uint256) {
        return
            uint256(
                keccak256(
                    abi.encodePacked(
                        block.timestamp,
                        block.prevrandao,
                        msg.sender
                    )
                )
            ) % MaxChance;
    }

    // View functions
    function getMintFee() public view returns (uint256) {
        return i_mintFee;
    }

    function getDogTokenUris() public view returns (string[] memory) {
        return s_dogTokenUris;
    }

    function getTokenId() public view returns (uint256) {
        return s_tokenId;
    }
}
