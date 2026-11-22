pragma solidity ^0.8.38;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyFirstNFTContract is ERC721, Ownable {
    uint256 private s_tokenCounter;
    mapping(uint256 => string) private s_tokenIdToUri;

    constructor() ERC721("CollectionName", "SYM") Ownable(msg.sender) { // TODO : Change the collection name and the symbol SYM by yours owns
        s_tokenCounter = 1;
    }

    function mintNft(string memory tokenUri) public onlyOwner {   // TODO : If you want, change the name of the smartcontract
        s_tokenIdToUri[s_tokenCounter] = tokenUri;
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_ownerOf(tokenId) != address(0), "ERC721Metadata: URI query for nonexistent token");
        return s_tokenIdToUri[tokenId];
    }
}
