 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ForexEngine {

    address public owner;

    // currency pair => rate (example: USD/NGN = 1500)
    mapping(string => uint256) public rates;

    event RateUpdated(string pair, uint256 newRate);
    event TradeExecuted(address user, string pair, uint256 amount, uint256 result);

    constructor() {
    owner = msg.sender;

    rates["USD/NGN"] = 1500;
    rates["EUR/USD"] = 1;
    rates["GBP/USD"] = 1;
    rates["EUR/NGN"] = 1700;
    rates["GBP/NGN"] = 2000;
}

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // update forex rate (like oracle feed)
    function updateRate(string memory pair, uint256 newRate) public onlyOwner {
        rates[pair] = newRate;
        emit RateUpdated(pair, newRate);
    }

    // simple swap simulation
    function trade(string memory pair, uint256 amount) public returns (uint256) {
        uint256 rate = rates[pair];
        require(rate > 0, "Pair not supported");

        uint256 result = amount * rate;

        emit TradeExecuted(msg.sender, pair, amount, result);
        return result;
    }

    // view rate
    function getRate(string memory pair) public view returns (uint256) {
        return rates[pair];
    }
}
