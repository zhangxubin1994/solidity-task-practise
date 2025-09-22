// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OptimizedMerge {
    /**
     * @dev Gas优化的合并函数（避免多次条件判断）
     */
    function mergeOptimized(uint256[] memory arr1, uint256[] memory arr2) 
        public 
        pure 
        returns (uint256[] memory) 
    {
        uint256 n1 = arr1.length;
        uint256 n2 = arr2.length;
        uint256 total = n1 + n2;
        uint256[] memory result = new uint256[](total);
        
        uint256 i = 0;
        uint256 j = 0;
        
        // 使用unchecked块来节省Gas
        unchecked {
            for (uint256 k = 0; k < total; k++) {
                if (i < n1 && (j >= n2 || arr1[i] <= arr2[j])) {
                    result[k] = arr1[i];
                    i++;
                } else {
                    result[k] = arr2[j];
                    j++;
                }
            }
        }
        
        return result;
    }
}