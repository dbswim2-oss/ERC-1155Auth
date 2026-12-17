# ERC1155Auth

ERC-1155 token with role-based access control. Built with Foundry and OpenZeppelin.

## Features
- `mint`: creates a new token id with its own metadata URI
- `mintBatch`: mints batches of given ids
- `updateTokenUri`: changes the metadata URI of a token
- `hasToken`: checks whether an address holds a token

## Roles
| Role | Permissions | Granted by |
|---|---|---|
| `DEFAULT_ADMIN_ROLE` | grant and revoke roles | assigned to the deployer |
| `MINTER_ROLE` | `mint`, `mintBatch` | admin |
| `MANAGER_ROLE` | `updateTokenUri` | admin |

## Deployment
Base Sepolia: [`0xf5fA7398288A7a3451E965E73d573F16E5F02C59`](https://sepolia.basescan.org/address/0xf5fA7398288A7a3451E965E73d573F16E5F02C59)

## Setup
```shell
git clone --recurse-submodules https://github.com/dbswim2-oss/ERC-1155Auth.git
cd ERC-1155Auth
cp example.env .env
forge build
forge test
```
Fill in `.env` before running the scripts. Never commit it.

## Usage
RPC URL for Base Sepolia: `https://base-sepolia.api.onfinality.io/public`

1. Deploy, then put the contract address into `CONTRACT_ADDRESS` in `.env`:
```shell
forge script script/ERC1155AuthDeploy.s.sol:ERC1155AuthDeploy --rpc-url <rpc_url> --broadcast
```

2. Grant `MINTER_ROLE`:
```shell
forge script script/ERC1155GrandMinterRole.s.sol:ERC1155GrandMinterRole --rpc-url <rpc_url> --broadcast --sig "run(address)" <minter_address>
```

3. Mint:
```shell
forge script script/ERC1155Mint.s.sol:ERC1155Mint --rpc-url <rpc_url> --broadcast --sig "run(address,uint256,string)" <recipient> <amount> <token_uri>
```

4. Optional: grant `MANAGER_ROLE` (the prompt asks for the admin private key):
```shell
cast send <contract_address> "grantRole(bytes32,address)" $(cast keccak "MANAGER_ROLE") <manager_address> --rpc-url <rpc_url> --interactive
```

## Known limitations
- `mintBatch` accepts arbitrary ids and does not update `currentTokenId`, so a later `mint` can reuse an existing id and overwrite its URI.
- Tokens with new ids created by `mintBatch` have no URI.
- The `URI` event is not emitted when metadata changes.

## License
MIT