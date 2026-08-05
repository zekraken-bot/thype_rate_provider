// SPDX-License-Identifier: GPL-3.0-only
pragma solidity 0.8.26;

interface IRateProvider {
    function getRate() external view returns (uint256);
}

interface IStakingAccountant {
    function kHYPEToHYPE(uint256 kHYPEAmount) external view returns (uint256);
}

/**
 * @title KHYPERateProvider
 * @notice Balancer-compatible rate provider for kHYPE → HYPE on HyperEVM.
 * @dev Wraps Kinetiq StakingAccountant.kHYPEToHYPE(1 ether).
 */
contract KHYPERateProvider is IRateProvider {
    IStakingAccountant public immutable stakingAccountant;

    constructor(IStakingAccountant _stakingAccountant) {
        stakingAccountant = _stakingAccountant;
    }

    /// @notice Returns the HYPE value of 1 kHYPE
    function getRate() external view override returns (uint256) {
        return stakingAccountant.kHYPEToHYPE(1 ether);
    }
}
