// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function transfer(address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract BuckshotVault {
    IERC20 public immutable token;
    address public owner;

    struct ActiveMatch {
        uint256 stake;
        uint256 potentialPayout;
        bool active;
    }

    mapping(address => ActiveMatch) public matches;

    event MatchStarted(address indexed player, uint256 stake, uint256 potentialPayout);
    event MatchSettled(address indexed player, bool playerWon, uint256 payout);
    event BankrollFunded(address indexed funder, uint256 amount);
    event BankrollWithdrawn(address indexed to, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address _tokenAddress) {
        require(_tokenAddress != address(0), "Invalid token address");
        token = IERC20(_tokenAddress);
        owner = msg.sender;
    }

    function fundBankroll(uint256 amount) external {
        require(amount > 0, "Amount must be > 0");
        require(token.transferFrom(msg.sender, address(this), amount), "Fund transfer failed");
        emit BankrollFunded(msg.sender, amount);
    }

    /// @notice Locks player's CGLD stake when starting a Buckshot round (1.8x payout)
    function startMatch(uint256 stakeAmount) external {
        require(stakeAmount > 0, "Stake must be > 0");
        require(!matches[msg.sender].active, "Match already active");

        uint256 payout = (stakeAmount * 18) / 10; // 1.8x payout
        require(token.balanceOf(address(this)) >= payout, "Insufficient vault bankroll");

        require(token.transferFrom(msg.sender, address(this), stakeAmount), "Stake transfer failed");

        matches[msg.sender] = ActiveMatch({
            stake: stakeAmount,
            potentialPayout: payout,
            active: true
        });

        emit MatchStarted(msg.sender, stakeAmount, payout);
    }

    /// @notice Settles the round: transfers 1.8x CGLD if won, or keeps the locked stake if lost
    function settleMatch(bool playerWon) external {
        ActiveMatch storage m = matches[msg.sender];
        require(m.active, "No active match");

        uint256 payoutToSend = playerWon ? m.potentialPayout : 0;
        m.active = false;
        m.stake = 0;
        m.potentialPayout = 0;

        if (playerWon && payoutToSend > 0) {
            require(token.balanceOf(address(this)) >= payoutToSend, "Vault bankroll short");
            require(token.transfer(msg.sender, payoutToSend), "Payout transfer failed");
        }

        emit MatchSettled(msg.sender, playerWon, payoutToSend);
    }

    function withdrawBankroll(uint256 amount) external onlyOwner {
        require(token.transfer(owner, amount), "Withdraw failed");
        emit BankrollWithdrawn(owner, amount);
    }
}