// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;
import "../src/EvidenceRegistry.sol";
contract EvidenceRegistryTest {
    function testRegister() public {
        EvidenceRegistry registry = new EvidenceRegistry();
        bytes32 digest = sha256("evidence");
        registry.register(digest);
        require(registry.exists(address(this), digest));
        require(registry.registeredAt(address(this), digest) == block.number);
    }
    function testDuplicateReverts() public {
        EvidenceRegistry registry = new EvidenceRegistry();
        bytes32 digest = sha256("evidence");
        registry.register(digest);
        (bool ok,) = address(registry).call(abi.encodeCall(registry.register, (digest)));
        require(!ok);
    }
    function testZeroReverts() public {
        EvidenceRegistry registry = new EvidenceRegistry();
        (bool ok,) = address(registry).call(abi.encodeCall(registry.register, (bytes32(0))));
        require(!ok);
    }
}
