# SimpleVotingSystem_Solidity
# Simple Voting System

This is my submission for Task 2 (Part B) of the Kharagpur Blockchain Society Core Team Selection. It's a basic two-candidate voting contract written in Solidity (`^0.8.20`) and my first smart contract after going through CryptoZombies.

## Files in this repo
- `simple_voting.sol` — the main voting contract
- `ownable.sol` — handles ownership and the `onlyOwner` modifier so only the deployer can pause or reopen voting (I reused this pattern from CryptoZombies Lesson 3 and inherited it instead of rewriting it)

## What it does
- Lets any wallet vote for **Candidate 1** or **Candidate 2** using `vote(uint candidateId)`.
- Tracks who has already voted with `mapping(address => bool) public hasvoted`, so each address only gets one vote.
- Rejects any ID other than `1` or `2` with `"Invalid candidate ID"` so nobody accidentally wastes their vote on a bad input.
- Returns both vote counts at once with `getVotes()`.
- **Bonus:** Includes a `VotingActive` flag (starts as `true` on deployment) and a `setVotingStatus(bool _status)` function restricted to `onlyOwner`, so voting can be turned on or off by the admin.

## How to test it in Remix
1. Put both `simple_voting.sol` and `ownable.sol` in the **same folder** in [Remix IDE](https://remix.ethereum.org) (otherwise the `./ownable.sol` import won't resolve).
2. Compile `simple_voting.sol` with Solidity `0.8.20` (or any newer `0.8.x`).
3. Deploy it on **Remix VM** — the account you deploy from becomes the owner/admin.
4. Try these checks:
   - Vote `1` from Account 1, then call `getVotes()` → should return `1, 0`.
   - Try voting again from Account 1 → should fail.
   - Switch to Account 2 and try `vote(3)` → should fail with `"Invalid candidate ID"`.
   - Vote `2` from Account 2 → `getVotes()` should return `1, 1`.
   - Try `setVotingStatus(false)` from Account 2 → should fail since it's not the owner.
   - Switch back to Account 1, call `setVotingStatus(false)`, and try voting from Account 3 → should fail because voting is closed.
