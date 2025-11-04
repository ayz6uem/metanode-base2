// SPDX-License-Identifier: MIT
pragma solidity ~0.8.0;

contract Voting {
    
    mapping(string name=> uint count) votes;

    function vote(string calldata name) public {
        votes[name] += 1;
    }

    function getVotes(string calldata name) public view returns (uint) {
        return votes[name];
    }

    function resetVotes(string calldata name) public {
        votes[name] = 0;
    }

}