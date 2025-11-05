// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

// 测试网合约地址 0xaD0c2cE2AC162145b9aAeB65490E98133F143c89
contract MyPicture is ERC721  {

    uint256 nextNFT;

    mapping(uint256 tokenId => string tokenURI) metadatas;

    constructor() ERC721("MyPicture", "MPIC") {}

    function mintNFT(string memory uri) external payable returns(uint256) {
        require(msg.value > 0, "must send more then zero.");
        uint256 _tokenId = nextNFT++;
        _safeMint(msg.sender, _tokenId);
        metadatas[_tokenId] = uri;
        return _tokenId;
    }
    
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        return metadatas[tokenId];
    }
}