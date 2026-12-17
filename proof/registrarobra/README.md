# Bitcoin Blockchain Provenance (RegistrarObra)

This directory contains independent prior-art proofs anchored in the **Bitcoin mainnet** via [RegistrarObra](https://registrarobra.com.br) (OpenTimestamps / Merkle root anchoring) for **`multi-tu-cpuid-c17` (`ZND-08`)**.

## Bitcoin Mainnet Anchor Summary

| Field | Value |
| :--- | :--- |
| **Bitcoin Block** | `#980431` |
| **Block Timestamp** | `2026-12-16 16:11:14 UTC` (`16/12/2026 13:11:14 BRT`) |
| **Block Hash** | `0000000000000000000064c7885363f3b21fab4d062dfe08822c59845a798615` |
| **Bitcoin Transaction (TXID)** | [`649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f`](https://mempool.space/tx/649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f) |
| **Declared Author / Holder** | `R. Morbeck` (`Merun Labs Ltda · CNPJ 42.879.955/0001-00`) |

## Anchored Artifacts (`v1.0.0` Prior Art)

| Artifact | SHA-256 | Certificates | OpenTimestamps Proof |
| :--- | :--- | :--- | :--- |
| `ZND-08_Multi_TU_Isolation_CPUID_AVX2_C17_EN.pdf` *(v1.0 EN)* | `9138cbbe2e57c372e3c41391c54a646c0ffbdce6292aa5f894cd8634640a49ae` | [`paper-en/`](paper-en/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-CD211AF0.ots`](ots/prova-blockchain-arquivo-CD211AF0.ots) |
| `ZND-08_Isolamento_Multi_TU_CPUID_AVX2_C17_PT-BR.pdf` *(v1.0 PT-BR)* | `71f3d756581dd52e0f0d5ce44e0fffb13beb51b889ed541e17f7b375c0bac7db` | [`paper-pt-br/`](paper-pt-br/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-5BCCAE5A.ots`](ots/prova-blockchain-arquivo-5BCCAE5A.ots) |
| `ZND-08_multi-tu-cpuid-c17_v1.0.0.zip` *(v1.0.0 source archive)* | `ba6d000d434eff06b3c48460aee8cf4250ea163d5eefe92320656d2f3036e2ca` | [`source-v1.0.0/`](source-v1.0.0/) (`en`) | [`ots/prova-blockchain-arquivo-C7B12B16.ots`](ots/prova-blockchain-arquivo-C7B12B16.ots) |

## Independent Verification (Zero Third-Party Trust Required)

### 1. Verify Online
- **Bitcoin Explorer (TX):** https://mempool.space/tx/649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f
- **Bitcoin Explorer (Block):** https://mempool.space/block/0000000000000000000064c7885363f3b21fab4d062dfe08822c59845a798615
- **RegistrarObra Public Portal:**
  - Paper EN: https://registrarobra.com.br/verificar?hash=9138cbbe2e57c372e3c41391c54a646c0ffbdce6292aa5f894cd8634640a49ae
  - Paper PT-BR: https://registrarobra.com.br/verificar?hash=71f3d756581dd52e0f0d5ce44e0fffb13beb51b889ed541e17f7b375c0bac7db
  - Source `v1.0.0`: https://registrarobra.com.br/verificar?hash=ba6d000d434eff06b3c48460aee8cf4250ea163d5eefe92320656d2f3036e2ca

### 2. Verify Independently via OpenTimestamps (`ots`)
```bash
# Requires opentimestamps-client (`pip install opentimestamps-client`)
ots verify proof/registrarobra/ots/prova-blockchain-arquivo-CD211AF0.ots -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show d3f3a93:paper/ZND-08_Multi_TU_Isolation_CPUID_AVX2_C17_EN.pdf
ots verify proof/registrarobra/ots/prova-blockchain-arquivo-5BCCAE5A.ots -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show d3f3a93:paper/ZND-08_Isolamento_Multi_TU_CPUID_AVX2_C17_PT-BR.pdf
```

> **Version Provenance Note (`v1.0` Anchor vs. `v1.2` PDFs):** The SHA-256 digests and OpenTimestamps (`.ots`) proofs in this directory anchor the **initial `v1.0` release** prior to subsequent `v1.1`/`v1.2` academic revisions. To verify the `.ots` proofs against the exact anchored `v1.0` bytes, extract the `v1.0` file via `git show d3f3a93:paper/<file>.pdf > /tmp/v10.pdf` (when present in repository history) or use the original `v1.0` Zenodo archival zip rather than passing the revised `v1.2` PDF in `paper/`.
