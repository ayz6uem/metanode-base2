// SPDX-License-Identifier: MIT
pragma solidity ~0.8.0;

contract IntToRoman {

    function intToRoman(int num) public pure returns (string memory) {
        
        string memory result = "";
        while (num > 0) {
            int m = pickIntValue(num);
            if ((num / m) > 0) {
                int t = num / m;
                if (t == 9) {
                    result = string.concat(result, romanValue(9 * m));
                    num -= t * m;
                    continue ;
                }
                if (t == 4) {
                    result = string.concat(result, romanValue(4 * m));
                    num -= t * m;
                    continue ;
                }
                if (t >= 5) {
                    result = string.concat(result, romanValue(5 * m));
                    num -= 5 * m;
                    continue ;
                }
                num -= t * m;
                for (int j=0;j<t;j++) {
                    result = string.concat(result, romanValue(m));
                }
            }
        }

        return result;
    }
    

    function pickIntValue(int num) private pure returns (int) {
        if (num >= 1000) {
            return 1000;
        }
        if (num >= 100) {
            return 100;
        }
        if (num >= 10) {
            return 10;
        }
        return 1;
    }

    function romanValue(int num) private pure returns (string memory) {
        if (num == 1000) {
            return "M";
        }
        if (num == 900) {
            return "CM";
        }
        if (num == 500) {
            return "D";
        }
        if (num == 400) {
            return "CD";
        }
        if (num == 100) {
            return "C";
        }
        if (num == 90) {
            return "XC";
        }
        if (num == 50) {
            return "L";
        }
        if (num == 40) {
            return "XL";
        }
        if (num == 10) {
            return "X";
        }
        if (num == 9) {
            return "IX";
        }
        if (num == 5) {
            return "V";
        }
        if (num == 4) {
            return "IV";
        }
        if (num == 1) {
            return "I";
        }
        return "";
    }


}