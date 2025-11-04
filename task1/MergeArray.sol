// SPDX-License-Identifier: MIT
pragma solidity ~0.8.0;

contract MergeArray{

    function merge(uint8[] memory arr1, uint8[] memory arr2) public pure returns (uint8[] memory) {
        uint8[] memory arr3 = new uint8[](arr1.length + arr2.length);
        uint256 i = 0;
        uint256 j = 0;
        while (i < arr1.length || j < arr2.length) {
            if (i >= arr1.length && j < arr2.length) {
                arr3[i + j] = arr2[j];
                j ++;
                continue;
            }
            if (i < arr1.length && j >= arr2.length) {
                arr3[i + j] = arr1[i];
                i ++;
                continue;
            }
            if (arr1[i] <= arr2[j]) {
                arr3[i + j] = arr1[i];
                i ++;
                continue;
            }
            if (arr1[i] > arr2[j]) {
                arr3[i + j] = arr2[j];
                j ++;
                continue;
            }
        }
        return arr3;
    }
}