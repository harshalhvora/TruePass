// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TruePassStock is ERC1155, Ownable {
    // Mapping to track if an event token has been minted
    mapping(uint256 => bool) public eventMinted;

    // Constructor sets the URI for token metadata and the initial owner
    constructor(string memory uri, address initialOwner)
        ERC1155(uri)
        Ownable(initialOwner)
    {}

    // Function to mint stock for a new event
    function mintStock(
        uint256 _tokenId,
        uint256 _amount
    ) public onlyOwner {
        require(!eventMinted[_tokenId], "TruePass: Token already minted for this event ID");
        require(_amount > 0, "TruePass: Mint amount must be greater than zero");

        // Mint to the contract owner (Organizer)
        _mint(owner(), _tokenId, _amount, "");

        // Mark the token ID as minted
        eventMinted[_tokenId] = true;
    }
}