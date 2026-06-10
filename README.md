# Forex Engine Smart Contract

## Overview

Forex Engine is a Solidity smart contract that simulates a simple foreign exchange (Forex) trading platform. The contract allows the owner to manage exchange rates for currency pairs and allows users to simulate currency conversions based on those rates.

This project was developed using Foundry as a blockchain development capstone project.

---

## Features

* Store exchange rates for multiple currency pairs
* Update exchange rates through owner-only access control
* Simulate Forex trades
* Emit events for rate updates and trade execution
* Automated test coverage using Foundry
* Local deployment using Anvil

---

## Supported Currency Pairs

* USD/NGN
* EUR/USD
* GBP/USD
* EUR/NGN
* GBP/NGN

---

## Smart Contract Functions

### updateRate(string pair, uint256 newRate)

Updates the exchange rate of a currency pair.

**Access:** Owner only

### trade(string pair, uint256 amount)

Simulates a Forex trade and returns the converted amount.

### getRate(string pair)

Returns the current exchange rate for a currency pair.

---

## Events

### RateUpdated

Emitted whenever an exchange rate is updated.

### TradeExecuted

Emitted whenever a trade is executed.

---

## Project Structure

```text
src/
 └── ForexEngine.sol

script/
 └── DeployForex.s.sol

test/
 └── ForexEngineTest.t.sol
```

---

## Installation

Clone the repository:

```bash
git clone <repository-url>
cd forex-capstone
```

Install dependencies:

```bash
forge install
```

---

## Build

```bash
forge build
```

---

## Run Tests

```bash
forge test
```

---

## Start Local Blockchain

```bash
anvil
```

---

## Deploy Contract

```bash
forge script script/DeployForex.s.sol:DeployForex \
--rpc-url http://127.0.0.1:8545 \
--broadcast \
--private-key <private-key>
```

---

## Test Coverage

The project includes tests for:

* Initial exchange rates
* Exchange rate updates
* Trade execution
* Unsupported currency pair handling
* Owner-only access control

---

## Future Improvements

* Integrate real Forex price feeds using Chainlink
* Add token-based settlements
* Support more currency pairs
* Implement transaction fees
* Create a frontend dashboard

---

## Technologies Used

* Solidity
* Foundry
* Forge
* Cast
* Anvil
* Ethereum Virtual Machine (EVM)

