# [EVM](https://ethereum.org/developers/docs/evm/)
unlike any other blockchain which is refered to as a distributed ledger, Ethereum is a distributed state machine.
Ethereum's state is a large data structure which holds not only all accounts and balances, but a machine state

Ethereum -> Blockchain
Ether -> currency
EVM -> Enviornment to execute blockchain

EVM behaves as a mathematical function

```latex
Y(S, T) = S'
```

where S is initial state, T is set of transactions, Y is ethereum state transition function, and S' is output state

**State**

In the context of Ethereum, the state is an enormous data structure called a modified Merkle Patricia Trie, which keeps all accounts linked by hashes and reducible to a single root hash stored on the blockchain.

**Transactions**

Transactions are cryptographically signed instructions from accounts. There are two types of transactions:
1. those which result in message calls: calls bytecode of called contract
2. those which result in contract creation: creation of new contract account containing compiled bytecode

# Solidity Contract compilation

```mermaid
flowchart TD
    A --> B --> C & D
    D --> E --> F
    A["Contract source .sol files"]
    B["solidity compiler"]
    C["ABI"]
    D["bytecode"]
    E["opcode"]
    F["Ethereum blockchain"]
```

## Important notes
- contract bytecode is public in readable form
- contract does not have to be public
- bytecode is immutable
- ABI acts as bridge between applications and smart contracts
- ABI and bytecode cannot be generated without source code
- [Opcode](https://ethereum.org/developers/docs/evm/opcodes/)

# Mainnet vs Testnet
| Mainnet                              | Testnet                                    |
| ------------------------------------ | ------------------------------------------ |
| Used for actual transaction of value | Used for testing smart contracts and dapps |
| NW ID is 1                           | NW ID is 3, 4, 42                          |
| Ethereum                             | Rinkey by testnet                          |


# [Solidity](https://docs.soliditylang.org/en/v0.8.36/introduction-to-smart-contracts.html)

## Smart Contracts
A contract in the sense of Solidity is a collection of code (its functions) and data (its state) that resides at a specific address on the Ethereum blockchain.

## Accounts
There are two kinds of accounts in Ethereum which share the same address space: 
1. Externally-owned accounts that are controlled by public-private key pairs (i.e. humans) 
2. contract accounts which are controlled by the code stored together with the account.


A transaction is a message that is sent from one account to another account (which might be the same or empty, see below). 
It can include binary data (which is called “payload”) and Ether.

If the target account contains code, that code is executed and the payload is provided as input data.

## Storage
The Ethereum Virtual Machine has different areas where it can store data with the most prominent being storage, transient storage, memory and the stack.
Storage is a key-value store that maps 256-bit words to 256-bit words.

```latex
1 bit = 2^1 states
1 byte = 8 bits = 256 states (0-255) = 1 ASCII char
1 word = 32 bytes = 256 bits = 2^256 states = 32 ASCII char
```

An Ethereum address is 20 bytes = 160 bits = 40hex values, the remaining 12 bytes are zeros, so the eventual address is zero padded with 96 zero bits or 24 hex zeroes
total possible address using this representation are: 2^160 = 1.46 x 10^48 total addresses
