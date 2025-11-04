// SPDX-License-Identifier: MIT
pragma solidity ~0.8.13;

contract RomanToInt {
    function romanToInt(string calldata str) public pure returns (int256) {
        bytes memory arr = bytes(str);
        int256 len = int256(arr.length);
        int256 result = 0;
        int256 prev = 0;
        for (int256 i = len - 1;i>=0;i--) {
            int256 v = intValue(arr[uint(i)]);
            if (i == len - 1 || v >= prev) {
                prev = v;
                result += v;
            } else {
                prev = 0;
                result -= v;
            }

        }
        return result;
    }

    function intValue(bytes1 c) private pure returns (int256) {
        if (c == 'I') {
            return 1;
        }
        if (c == 'V') {
            return 5;
        }
        if (c == 'X') {
            return 10;
        }
        if (c == 'L') {
            return 50;
        }
        if (c == 'C') {
            return 100;
        }
        if (c == 'D') {
            return 500;
        }
        if (c == 'M') {
            return 1000;
        }
        return 0;
    }
}