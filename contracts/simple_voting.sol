// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./ownable.sol";

contract simpleVoting is Ownable{

uint public Candidate1Votes;
uint public Candidate2Votes;

mapping(address=>bool) public hasvoted;
 bool public VotingActive;
constructor(){
    VotingActive = true;
}
function setVotingStatus(bool _status) public onlyOwner{
    VotingActive = _status;
}
function vote(uint candidateId) public {
require(VotingActive);
require(!hasvoted[msg.sender]);
require(candidateId == 1 || candidateId == 2, "Invalid candidate ID");
if(candidateId == 1){
    Candidate1Votes++;
    hasvoted[msg.sender] = true;

}
else if(candidateId == 2){
    Candidate2Votes++;
    hasvoted[msg.sender] = true;
}

}

function getVotes() public view returns(uint , uint){
    return (Candidate1Votes , Candidate2Votes);
    
}
}