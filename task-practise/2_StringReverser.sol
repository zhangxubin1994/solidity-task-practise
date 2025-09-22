// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StringReverser {
    /**
     * @dev 反转字符串
     * @param input 输入的字符串
     * @return 反转后的字符串
     */
    function reverseString(string memory input) public pure returns (string memory) {
        // 将字符串转换为字节数组
        bytes memory inputBytes = bytes(input);
        uint256 length = inputBytes.length;
        
        // 创建相同长度的字节数组用于存储结果
        bytes memory reversedBytes = new bytes(length);
        
        // 反转字符
        for (uint256 i = 0; i < length; i++) {
            reversedBytes[i] = inputBytes[length - 1 - i];
        }
        
        // 将字节数组转换回字符串
        return string(reversedBytes);
    }
}