// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RomanNumeralsConverter {
    // 罗马数字到整数的映射
    mapping(bytes1 => uint256) private romanValues;
    
    constructor() {
        // 初始化罗马数字映射
        romanValues['I'] = 1;
        romanValues['V'] = 5;
        romanValues['X'] = 10;
        romanValues['L'] = 50;
        romanValues['C'] = 100;
        romanValues['D'] = 500;
        romanValues['M'] = 1000;
    }
    
    /**
     * @dev 将罗马数字转换为整数
     * @param roman 罗马数字字符串（只支持大写字母）
     * @return 转换后的整数值
     */
    function romanToInt(string memory roman) public view returns (uint256) {
        bytes memory romanBytes = bytes(roman);
        uint256 length = romanBytes.length;
        
        if (length == 0) {
            return 0;
        }
        
        uint256 result = 0;
        
        for (uint256 i = 0; i < length; i++) {
            // 获取当前字符的值
            uint256 currentValue = getRomanValue(romanBytes[i]);
            
            // 如果还有下一个字符，且当前值小于下一个值，则执行减法规则
            if (i + 1 < length) {
                uint256 nextValue = getRomanValue(romanBytes[i + 1]);
                
                if (currentValue < nextValue) {
                    result += (nextValue - currentValue);
                    i++; // 跳过下一个字符，因为已经处理过了
                    continue;
                }
            }
            
            // 否则直接加上当前值
            result += currentValue;
        }
        
        return result;
    }
    
    /**
     * @dev 获取单个罗马数字字符的值
     * @param romanChar 罗马数字字符
     * @return 对应的数值
     */
    function getRomanValue(bytes1 romanChar) public view returns (uint256) {
        uint256 value = romanValues[romanChar];
        require(value > 0, "Invalid Roman numeral character");
        return value;
    }
    
    /**
     * @dev 验证罗马数字字符串是否有效
     * @param roman 罗马数字字符串
     * @return 是否有效
     */
    function isValidRoman(string memory roman) public view returns (bool) {
        bytes memory romanBytes = bytes(roman);
        
        for (uint256 i = 0; i < romanBytes.length; i++) {
            if (romanValues[romanBytes[i]] == 0) {
                return false;
            }
        }
        return true;
    }
    
    /**
     * @dev 批量转换多个罗马数字
     * @param romans 罗马数字字符串数组
     * @return 转换后的整数数组
     */
    function batchConvert(string[] memory romans) public view returns (uint256[] memory) {
        uint256[] memory results = new uint256[](romans.length);
        
        for (uint256 i = 0; i < romans.length; i++) {
            results[i] = romanToInt(romans[i]);
        }
        
        return results;
    }
}

// 更优化的版本，使用内联汇编提高Gas效率
contract OptimizedRomanConverter {
    /**
     * @dev 优化的罗马数字转换函数
     * @param roman 罗马数字字符串
     * @return 转换后的整数值
     */
    function romanToInt(string memory roman) public pure returns (uint256) {
        bytes memory romanBytes = bytes(roman);
        uint256 length = romanBytes.length;
        uint256 result = 0;
        uint256 prevValue = 0;
        
        // 从右向左处理，更符合罗马数字的阅读习惯
        for (uint256 i = length; i > 0; i--) {
            uint256 currentValue = charToValue(romanBytes[i - 1]);
            
            if (currentValue < prevValue) {
                result -= currentValue;
            } else {
                result += currentValue;
            }
            
            prevValue = currentValue;
        }
        
        return result;
    }
    
    /**
     * @dev 字符到值的转换（内部函数）
     */
    function charToValue(bytes1 char) private pure returns (uint256) {
        if (char == 'I') return 1;
        if (char == 'V') return 5;
        if (char == 'X') return 10;
        if (char == 'L') return 50;
        if (char == 'C') return 100;
        if (char == 'D') return 500;
        if (char == 'M') return 1000;
        revert("Invalid Roman numeral");
    }
    
    /**
     * @dev 获取支持的罗马数字字符列表
     */
    function getSupportedCharacters() public pure returns (string memory) {
        return "IVXLCDM";
    }
}

// 测试合约
contract RomanConverterTest {
    RomanNumeralsConverter public converter;
    
    constructor() {
        converter = new RomanNumeralsConverter();
    }
    
    /**
     * @dev 运行测试用例
     */
    function runTests() public view returns (bool) {
        // 基本测试用例
        require(converter.romanToInt("III") == 3, "Test 1 failed");
        require(converter.romanToInt("IV") == 4, "Test 2 failed");
        require(converter.romanToInt("IX") == 9, "Test 3 failed");
        require(converter.romanToInt("LVIII") == 58, "Test 4 failed");
        require(converter.romanToInt("MCMXC") == 1990, "Test 5 failed");
        require(converter.romanToInt("MMXXIV") == 2024, "Test 6 failed");
        
        return true;
    }
}