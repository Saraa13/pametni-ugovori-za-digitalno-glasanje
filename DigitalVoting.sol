// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DigitalVoting {

    address public owner;
    bool public votingOpen;

    struct Candidate {
        string name;
        uint voteCount;
    }

    mapping(address => bool) public hasVoted;
    Candidate[] public candidates;

    constructor(string[] memory candidateNames) {
        owner = msg.sender;
        votingOpen = true;

        for (uint i = 0; i < candidateNames.length; i++) {
            candidates.push(Candidate({
                name: candidateNames[i],
                voteCount: 0
            }));
        }
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Samo vlasnik moze da izvrsi ovu akciju.");
        _;
    }

    modifier votingIsActive() {
        require(votingOpen == true, "Glasanje je zavrseno.");
        _;
    }

    function vote(uint candidateIndex) public votingIsActive {
        require(!hasVoted[msg.sender], "Vec ste glasali.");
        require(candidateIndex < candidates.length, "Nevalidan kandidat.");

        hasVoted[msg.sender] = true;
        candidates[candidateIndex].voteCount += 1;
    }

    function endVoting() public onlyOwner {
        votingOpen = false;
    }

    function getCandidates() public view returns (string[] memory names, uint[] memory voteCounts) {

        names = new string[](candidates.length);
        voteCounts = new uint[](candidates.length);

        for (uint i = 0; i < candidates.length; i++) {
            names[i] = candidates[i].name;
            voteCounts[i] = candidates[i].voteCount;
        }

        return (names, voteCounts);
    }
}