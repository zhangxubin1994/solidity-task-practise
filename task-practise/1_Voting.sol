// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {
    // 存储候选人得票数的映射
    mapping(string => uint256) private _votes;
    
    // 存储所有候选人的数组，用于重置功能
    string[] private _candidates;
    
    // 事件：当有人投票时触发
    event Voted(address indexed voter, string candidate, uint256 newVoteCount);
    
    // 事件：当投票被重置时触发
    event VotesReset(address indexed resetBy);
    
    // 投票函数
    function vote(string memory candidate) public {
        require(bytes(candidate).length > 0, "Candidate name cannot be empty");
        
        // 如果是第一次给这个候选人投票，将其添加到候选人数组
        if (_votes[candidate] == 0) {
            _candidates.push(candidate);
        }
        
        _votes[candidate] += 1;
        emit Voted(msg.sender, candidate, _votes[candidate]);
    }
    
    // 获取候选人得票数
    function getVotes(string memory candidate) public view returns (uint256) {
        return _votes[candidate];
    }
    
    // 重置所有候选人的得票数
    function resetVotes() public {
        for (uint256 i = 0; i < _candidates.length; i++) {
            _votes[_candidates[i]] = 0;
        }
        
        // 清空候选人数组
        delete _candidates;
        
        emit VotesReset(msg.sender);
    }
    
    // 获取候选人数量
    function getCandidateCount() public view returns (uint256) {
        return _candidates.length;
    }
}