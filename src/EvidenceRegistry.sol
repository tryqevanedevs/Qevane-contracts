// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

/// @notice Records sender-specific evidence commitments, without validating their truth.
contract EvidenceRegistry {
    mapping(address => mapping(bytes32 => uint256)) public registeredAt;
    mapping(address => mapping(bytes32 => bool)) public exists;
    event EvidenceRegistered(address indexed registrant, bytes32 indexed digest, uint256 blockNumber);
    error InvalidDigest();
    error AlreadyRegistered();

    function register(bytes32 digest) external {
        if (digest == bytes32(0)) revert InvalidDigest();
        if (exists[msg.sender][digest]) revert AlreadyRegistered();
        exists[msg.sender][digest] = true;
        registeredAt[msg.sender][digest] = block.number;
        emit EvidenceRegistered(msg.sender, digest, block.number);
    }
}
