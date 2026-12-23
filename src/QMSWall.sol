// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title QMSWall
/// @notice A tiny on-chain GM wall for the QMS testnet (chain 19480).
/// @dev Holds no funds and has no owner or admin functions. Anyone can
///      leave one GM message per UTC day; streaks are tracked on-chain.
///      Messages live in events so the contract stays cheap to use.
///      Independent community project for the QMS ecosystem; not affiliated
///      with or endorsed by the QMS team.
contract QMSWall {
    uint256 public totalGms;
    uint256 public totalUsers;
    uint256 public bestStreak;
    address public bestStreakUser;

    struct User {
        uint256 lastDay;
        uint256 streak;
        uint256 gmCount;
    }

    mapping(address => User) public users;

    event Gm(address indexed user, uint256 day, uint256 streak, string message);

    error AlreadyGmedToday();
    error MessageTooLong();

    uint256 public constant MAX_MESSAGE_LENGTH = 140;

    /// @notice Leave today's GM. One per wallet per UTC day.
    /// @param message Short message stored in the Gm event (max 140 bytes).
    function gm(string calldata message) external {
        if (bytes(message).length > MAX_MESSAGE_LENGTH) revert MessageTooLong();

        uint256 today = block.timestamp / 1 days;
        User storage u = users[msg.sender];

        if (u.gmCount > 0 && u.lastDay == today) revert AlreadyGmedToday();

        if (u.gmCount == 0) {
            totalUsers += 1;
            u.streak = 1;
        } else if (u.lastDay == today - 1) {
            u.streak += 1;
        } else {
            u.streak = 1;
        }

        u.lastDay = today;
        u.gmCount += 1;
        totalGms += 1;
        if (u.streak > bestStreak) {
            bestStreak = u.streak;
            bestStreakUser = msg.sender;
        }

        emit Gm(msg.sender, today, u.streak, message);
    }

    /// @notice Stats for one wallet: last GM day, current streak, total GMs.
    function statsOf(address user)
        external
        view
        returns (uint256 lastDay, uint256 streak, uint256 gmCount)
    {
        User storage u = users[user];
        return (u.lastDay, u.streak, u.gmCount);
    }

    /// @notice Whether a wallet has already left today's GM.
    function hasGmedToday(address user) external view returns (bool) {
        User storage u = users[user];
        return u.gmCount > 0 && u.lastDay == block.timestamp / 1 days;
    }
}
