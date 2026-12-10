// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;
import "../src/EvidenceRegistry.sol";
contract IndependentRegistrant {
    function commit(EvidenceRegistry registry, bytes32 digest) external {
        registry.register(digest);
    }
}
contract EvidenceRegistryTest {
    function testIndependentRegistrants() public {
        EvidenceRegistry registry = new EvidenceRegistry();
        IndependentRegistrant other = new IndependentRegistrant();
        bytes32 digest = sha256("shared evidence");
        registry.register(digest);
        other.commit(registry, digest);
        require(registry.exists(address(this), digest));
        require(registry.exists(address(other), digest));
        require(!registry.exists(address(0), digest));
    }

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
