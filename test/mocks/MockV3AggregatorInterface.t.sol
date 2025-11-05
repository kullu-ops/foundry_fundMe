// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "chainlink-brownie-contracts/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol";

/**
 * @title MockV3Aggregator
 * @notice A simple mock for testing contracts that read from Chainlink price feeds
 */
contract MockV3Aggregator is AggregatorV3Interface {
    uint8 private _decimals;
    int256 private _latestAnswer;
    uint256 private _latestTimestamp;
    uint256 private _latestRound;

    mapping(uint256 => int256) private _getAnswer;
    mapping(uint256 => uint256) private _getTimestamp;
    mapping(uint256 => uint256) private _getStartedAt;

    constructor(uint8 decimals_, int256 initialAnswer_) {
        _decimals = decimals_;
        updateAnswer(initialAnswer_);
    }

    function updateAnswer(int256 answer_) public {
        _latestAnswer = answer_;
        _latestTimestamp = block.timestamp;
        _latestRound++;
        _getAnswer[_latestRound] = answer_;
        _getTimestamp[_latestRound] = block.timestamp;
        _getStartedAt[_latestRound] = block.timestamp;
    }

    // --- AggregatorV3Interface functions ---

    function decimals() external view override returns (uint8) {
        return _decimals;
    }

    function description() external pure override returns (string memory) {
        return "MockV3Aggregator for testing";
    }

    function version() external pure override returns (uint256) {
        return 4;
    }

    function getRoundData(
        uint80 _roundId
    )
        external
        view
        override
        returns (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        )
    {
        return (
            _roundId,
            _getAnswer[_roundId],
            _getStartedAt[_roundId],
            _getTimestamp[_roundId],
            _roundId
        );
    }

    function latestRoundData()
        external
        view
        override
        returns (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        )
    {
        return (
            uint80(_latestRound),
            _getAnswer[_latestRound],
            _getStartedAt[_latestRound],
            _getTimestamp[_latestRound],
            uint80(_latestRound)
        );
    }
}
