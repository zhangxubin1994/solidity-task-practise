// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
// Gas优化版本
contract OptimizedBinarySearch {
    /**
     * @dev Gas优化的二分查找（使用内联汇编）
     * @param arr 有序数组
     * @param target 目标值
     * @return 目标值索引
     */
    function binarySearchOptimized(uint256[] memory arr, uint256 target) 
        public 
        pure 
        returns (uint256) 
    {
        uint256 length = arr.length;
        if (length == 0) return type(uint256).max;
        
        uint256 left = 0;
        uint256 right = length;
        
        // 使用unchecked节省Gas
        unchecked {
            while (left < right) {
                uint256 mid = left + (right - left) / 2;
                
                if (arr[mid] == target) {
                    return mid;
                } else if (arr[mid] < target) {
                    left = mid + 1;
                } else {
                    right = mid;
                }
            }
        }
        
        return type(uint256).max;
    }
    
    /**
     * @dev 检查数组是否有序（辅助函数）
     */
    function isSorted(uint256[] memory arr) public pure returns (bool) {
        if (arr.length <= 1) return true;
        
        unchecked {
            for (uint256 i = 1; i < arr.length; i++) {
                if (arr[i] < arr[i - 1]) {
                    return false;
                }
            }
        }
        return true;
    }
}