// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RomanNumerals {
    // 罗马数字符号对应的数值（从大到小排序）
    uint16[] private values = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
    string[] private symbols = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"];
    
    /**
     * @dev 将整数转换为罗马数字
     * @param num 要转换的整数（1-3999）
     * @return 罗马数字字符串
     */
    function toRoman(uint16 num) public view returns (string memory) {
        require(num >= 1 && num <= 3999, "Number must be between 1 and 3999");
        
        bytes memory result;
        
        for (uint8 i = 0; i < values.length; i++) {
            while (num >= values[i]) {
                // 将字符串转换为bytes以便拼接
                bytes memory symbolBytes = bytes(symbols[i]);
                
                // 扩展result数组以容纳新符号
                bytes memory newResult = new bytes(result.length + symbolBytes.length);
                
                // 复制原有内容
                for (uint j = 0; j < result.length; j++) {
                    newResult[j] = result[j];
                }
                
                // 添加新符号
                for (uint k = 0; k < symbolBytes.length; k++) {
                    newResult[result.length + k] = symbolBytes[k];
                }
                
                result = newResult;
                num -= values[i];
            }
        }
        
        return string(result);
    }
    
    /**
     * @dev 优化的版本，使用固定大小的预分配数组
     * @param num 要转换的整数（1-3999）
     * @return 罗马数字字符串
     */
    function toRomanOptimized(uint16 num) public view returns (string memory) {
        require(num >= 1 && num <= 3999, "Number must be between 1 and 3999");
        
        // 最大可能的罗马数字长度是15个字符（3888: MMMDCCCLXXXVIII）
        bytes15 buffer;
        uint8 cursor = 0;
        
        for (uint8 i = 0; i < values.length; i++) {
            while (num >= values[i]) {
                bytes memory symbolBytes = bytes(symbols[i]);
                
                for (uint8 j = 0; j < symbolBytes.length; j++) {
                    // 将字符放入buffer的相应位置
                    assembly {
                        mstore8(add(buffer, cursor), byte(0, mload(add(symbolBytes, add(32, j)))))
                    }
                    cursor++;
                }
                
                num -= values[i];
            }
        }
        
        // 将bytes15转换为string
        bytes memory result = new bytes(cursor);
        for (uint8 i = 0; i < cursor; i++) {
            result[i] = buffer[i];
        }
        
        return string(result);
    }
    
    /**
     * @dev 使用字符串拼接的简化版本（Solidity 0.8.12+）
     */
    function toRomanSimple(uint16 num) public view returns (string memory) {
        require(num >= 1 && num <= 3999, "Number must be between 1 and 3999");
        
        string memory result;
        
        for (uint8 i = 0; i < values.length; i++) {
            while (num >= values[i]) {
                result = string(abi.encodePacked(result, symbols[i]));
                num -= values[i];
            }
        }
        
        return result;
    }
    
    /**
     * @dev 批量转换多个数字
     * @param nums 要转换的数字数组
     * @return 罗马数字字符串数组
     */
    function batchToRoman(uint16[] memory nums) public view returns (string[] memory) {
        string[] memory results = new string[](nums.length);
        
        for (uint16 i = 0; i < nums.length; i++) {
            results[i] = toRomanSimple(nums[i]);
        }
        
        return results;
    }
    
    /**
     * @dev 获取支持的数值范围
     */
    function getSupportedRange() public pure returns (uint16 min, uint16 max) {
        return (1, 3999);
    }
}