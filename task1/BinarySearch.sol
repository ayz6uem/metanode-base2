// SPDX-License-Identifier: MIT
pragma solidity ~0.8.0;

contract BinarySearch {

    function binarySearch(uint[] memory arr, uint target) public pure returns (int256) {
        uint256 left = 0;
        uint256 right = arr.length - 1;

        while(right >= left) {
            uint256 m = left + (right - left) / 2;
            uint mv = arr[m];
            if (mv == target) {
                return int256(m);
            }
            if (mv > target) {
                right = m - 1;
            }
            if (mv < target) {
                left = m + 1;
            }
        }
        return -1;
    }
}