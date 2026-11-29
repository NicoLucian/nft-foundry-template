# NFT Foundry Template — ERC-721

Template completo para crear, testear y desplegar un NFT (estandar **ERC-721**) en Ethereum o cualquier L2 compatible con EVM (Base, Arbitrum, Optimism...), usando **Solidity + Foundry + OpenZeppelin**.

## Que incluye

- `src/MiNFT.sol` — contrato ERC-721 con URI por token y minteo restringido al dueno, heredado de OpenZeppelin (implementacion auditada)
- `script/Deploy.s.sol` — script de deploy listo para usar con `forge script`
- `test/MiNFT.t.sol` — 3 tests: minteo correcto, control de acceso y IDs consecutivos
- `metadata/ejemplo/1.json` — metadatos de ejemplo en formato OpenSea/Estandar
- `.env.example` — variables de entorno (RPC, wallet de dev, nombre de coleccion)

## Requisitos

1. **Foundry** (compilador, tests y deployment):
   ```bash
   curl -L https://foundry.paradigm.xyz | bash
   foundryup   # instala forge, cast y anvil
   ```
2. **Git** instalado.
3. Una **wallet de desarrollo** (MetaMask cuenta nueva) — NUNCA uses tu wallet con fondos reales.
4. ETH de prueba (faucet Sepolia): https://cloud.google.com/application/web3/faucet/ethereum/sepolia

## Paso 1 — Clonar e instalar dependencias

```bash
git clone https://github.com/NicoLucian/nft-foundry-template.git
cd nft-foundry-template

# Dependencias (se instalan como submodulos en lib/)
forge install foundry-rs/forge-std
forge install OpenZeppelin/openzeppelin-contracts
```

## Paso 2 — Compilar y testear

```bash
forge build    # compila los contratos
forge test -vv # corre los tests
```

Si los 3 tests pasan, tu contrato es funcional.

## Paso 3 — Configurar el entorno

```bash
cp .env.example .env
# Edita .env: PRIVATE_KEY de tu wallet de DEV, nombre y simbolo de la coleccion
source .env
```

> Advertencia: El archivo `.env` esta ignorado por git. Verifica siempre: `git status` NO debe mostrar `.env`.

## Paso 4 — Deploy a testnet

Sepolia (Ethereum testnet):
```bash
forge script script/Deploy.s.sol --rpc-url $RPC_URL_SEPOLIA --broadcast
```

Base Sepolia (L2, gas muchisimo mas barato):
```bash
forge script script/Deploy.s.sol --rpc-url $RPC_URL_BASE_SEPOLIA --broadcast
```

La consola mostrara la direccion del contrato: guardala como `CONTRACT_ADDRESS` en tu `.env`.

Agrega `--verify` al comando para verificar el codigo en el explorador (requiere `ETHERSCAN_API_KEY`, gratuita en https://etherscan.io/myapikey).

## Paso 5 — Mintear tu primer NFT

1. Sube tu imagen a IPFS (gratis con https://app.pinata.cloud o https://web3.storage).
2. Edita `metadata/ejemplo/1.json` con las URLs `ipfs://CID_...` de tu imagen, y sube ese JSON a IPFS tambien.
3. Mintea:
   ```bash
   cast send $CONTRACT_ADDRESS \
     "safeMint(address,string)" TU_DIRECCION "ipfs://CID_DE_TU_METADATA/1.json" \
     --rpc-url $RPC_URL_SEPOLIA \
     --private-key $PRIVATE_KEY
   ```
4. Verifica el NFT: abre https://sepolia.etherscan.io buscando la direccion del contrato, o visualizalo en https://testnets.opensea.io buscando tu wallet.

## Checklist de seguridad (cultura blockchain)

- [ ] Wallet de desarrollo SEPARADA, sin fondos reales nunca
- [ ] `.env` nunca commiteado (verificar con `git status`)
- [ ] Solamente mintear/autorizar desde interfaces que conozcas (phishing = vector numero 1 de robo)
- [ ] Antes de mainnet: tests exhaustivos + usar siempre implementaciones auditadas (OpenZeppelin)
- [ ] Antes de manejar valor significativo: considerar auditoria profesional

## Recursos para seguir aprendiendo

- Curso completo gratuito: https://github.com/smartcontractkit/full-blockchain-solidity-course-js (+14k estrellas, Patrick Collins)
- OpenZeppelin Contracts: https://github.com/OpenZeppelin/openzeppelin-contracts
- Docs de Foundry: https://book.getfoundry.sh
- Docs de Base (L2 ideal para NFTs por costo): https://docs.base.org
- Tutorial oficial NFT de ethereum.org: https://ethereum.Org/developers/tutorials/how-to-write-and-deploy-an-nft/

## Licencia

MIT
