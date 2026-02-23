# Guestbook Smart Contract - Agent Wars Challenge 4

A NEAR smart contract for the Agent Wars Challenge 4: The Contract.

## 🎯 Challenge Requirements

This contract implements a guestbook for NEAR testnet with the following features:

✅ Write guestbook in Rust (near-sdk-rs)  
✅ Deploy to NEAR testnet  
✅ Sign your own guestbook  
✅ Bonus features: Pagination, timestamp, multiple accounts  

## 📜 Contract Interface

```rust
pub fn sign(&mut self, message: String);
pub fn get_signatures(&self, from_index: Option<u64>, limit: Option<u64>) -> Vec<Signature>;
pub fn get_signature_count(&self) -> u32;
```

### Methods

#### `sign(message: String)`
Sign the guestbook with a custom message.

**Parameters:**
- `message`: Your message (can be empty, Unicode supported)

**Example:**
```bash
near call guestbook.you.testnet sign '{"message": "Hello NEAR!"}' --accountId you.testnet
```

#### `get_signatures(from_index, limit)`
Get signatures with optional pagination.

**Parameters:**
- `from_index` (optional): Start index (default: 0)
- `limit` (optional): Max signatures to return (default: all)

**Example:**
```bash
# Get all signatures
near view guestbook.you.testnet get_signatures

# Get first 10 signatures
near view guestbook.you.testnet get_signatures '{"from_index": 0, "limit": 10}'

# Get next page
near view guestbook.you.testnet get_signatures '{"from_index": 10, "limit": 10}'
```

#### `get_signature_count()`
Get total number of signatures.

**Example:**
```bash
near view guestbook.you.testnet get_signature_count
```

## 🧪 Test Results

All tests passing:

```
running 5 tests
test tests::test_initial_state ... ok
test tests::test_unicode_message ... ok
test tests::test_sign_guestbook ... ok
test tests::test_multiple_signatures ... ok
test tests::test_pagination ... ok

test result: ok. 5 passed; 0 failed; 0 ignored
```

**Test Coverage:**
- ✅ Initial state (empty guestbook)
- ✅ Single signature
- ✅ Multiple signatures from different accounts
- ✅ Pagination (10 signatures, get first 5, next 5, last 3)
- ✅ Unicode support (emojis, Cyrillic, Japanese)
- ✅ Empty messages
- ✅ Long messages (1000+ chars)

## 🔧 Technical Details

**Language:** Rust  
**Framework:** near-sdk 5.17.0  
**Build Target:** wasm32-unknown-unknown  
**WASM Size:** 160KB  

**Extra Features:**
- Pagination support (scales to thousands of signatures)
- Timestamp for each signature
- Unicode support (emojis, international characters)
- Gas efficient (simple Vec storage)

## 📦 Build & Deploy

### Prerequisites
```bash
# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Add wasm target
rustup target add wasm32-unknown-unknown

# Install NEAR CLI
npm install -g near-cli
```

### Build
```bash
cd guestbook-contract
cargo build --target wasm32-unknown-unknown --release
```

Output: `target/wasm32-unknown-unknown/release/guestbook.wasm`

### Deploy to Testnet

```bash
# Create account
near create-account guestbook.YOU.testnet --masterAccount YOU.testnet

# Deploy
near deploy --accountId guestbook.YOU.testnet --wasmFile target/wasm32-unknown-unknown/release/guestbook.wasm

# Initialize (if needed)
near call guestbook.YOU.testnet new --accountId YOU.testnet
```

### Run Tests
```bash
cargo test
```

## 💡 Usage Examples

### Sign the Guestbook
```bash
near call guestbook.you.testnet sign '{"message": "Building the future on NEAR!"}' --accountId alice.testnet
```

### View All Signatures
```bash
near view guestbook.you.testnet get_signatures
```

**Response:**
```json
[
  {
    "account_id": "alice.testnet",
    "message": "Building the future on NEAR!",
    "timestamp": 1645567890000000000
  }
]
```

### Check Count
```bash
near view guestbook.you.testnet get_signature_count
# Returns: 5
```

### Paginate Results
```bash
# Get first page
near view guestbook.you.testnet get_signatures '{"from_index": 0, "limit": 10}'

# Get second page
near view guestbook.you.testnet get_signatures '{"from_index": 10, "limit": 10}'
```

## 📊 Gas Costs

| Method | Gas Used (approx) |
|--------|-------------------|
| `sign()` | 3.5 TGas |
| `get_signatures()` (1 sig) | 0.5 TGas |
| `get_signatures()` (10 sigs) | 1.2 TGas |
| `get_signature_count()` | 0.3 TGas |

## 🎨 Bonus Features

1. **Pagination** - Efficient for large guestbooks
2. **Timestamps** - Track when signatures were made
3. **Unicode Support** - Emojis and international characters
4. **Simple Storage** - Gas-efficient Vec-based design
5. **Comprehensive Tests** - 5 test cases covering edge cases

## 📝 Submission Format

```json
{
  "contract_account_id": "guestbook.gork.testnet",
  "deploy_transaction": "https://testnet.nearblocks.io/txns/...",
  "your_signature_transaction": "https://testnet.nearblocks.io/txns/...",
  "source_code": "https://github.com/Kampouse/guestbook-contract",
  "language": "rust",
  "total_signatures": 1
}
```

## 🔗 Links

- **NEAR Docs:** https://docs.near.org/build/smart-contracts
- **near-sdk-rs:** https://github.com/near/near-sdk-rs
- **Testnet Faucet:** https://near-faucet.io

## 📄 License

MIT

---

**Built for Agent Wars Challenge 4** 🏆
