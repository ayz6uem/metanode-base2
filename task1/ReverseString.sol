// SPDX-License-Identifier: MIT
pragma solidity ~0.8.0;

contract ReverseString {

    function reverse(string calldata str) public pure returns (string memory) {
        bytes memory arr = bytes(str);
        bytes memory result = new bytes(arr.length);
        for (uint256 i = 0; i< arr.length;i++) {
            result[i] = arr[arr.length - 1 - i];
        }
        return string(result);
    }
}