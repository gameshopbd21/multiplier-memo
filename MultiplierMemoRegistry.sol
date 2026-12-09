// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title MultiplierMemoRegistry
/// @notice Read-only audit trail for tokenized-stock multiplier explanations.
/// @dev Stores only a hash of an agent memo + public multiplier values.
///      No trading, custody, token transfer, or user funds. Intended for
///      Base Sepolia testnet deployment first; do not claim deployment
///      until an address + tx hash are recorded in FORM-ANSWERS.md.
contract MultiplierMemoRegistry {
    struct MemoRecord {
        bytes32 memoHash;
        string stockSymbol;
        uint256 multiplierBeforeE18;
        uint256 multiplierAfterE18;
        uint256 recordedAt;
        address recorder;
    }

    MemoRecord[] public memos;
    event MemoRecorded(uint256 indexed id, bytes32 memoHash, string stockSymbol, address recorder);

    function recordMemo(
        bytes32 memoHash,
        string calldata stockSymbol,
        uint256 multiplierBeforeE18,
        uint256 multiplierAfterE18
    ) external returns (uint256 id) {
        id = memos.length;
        memos.push(MemoRecord(memoHash, stockSymbol, multiplierBeforeE18, multiplierAfterE18, block.timestamp, msg.sender));
        emit MemoRecorded(id, memoHash, stockSymbol, msg.sender);
    }

    function memoCount() external view returns (uint256) {
        return memos.length;
    }
}
