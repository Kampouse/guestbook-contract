use near_sdk::{env, near};
use near_sdk::borsh::{self, BorshDeserialize, BorshSerialize};
use borsh::BorshSchema;
use schemars::JsonSchema;
use serde::{Serialize, Deserialize};

#[derive(BorshSerialize, BorshDeserialize, BorshSchema, JsonSchema, Serialize, Deserialize, Clone)]
pub struct Signature {
    pub account_id: String,
    pub message: String,
    pub timestamp: u64,
}

#[near(contract_state)]
pub struct Guestbook {
    signatures: Vec<Signature>,
}

impl Default for Guestbook {
    fn default() -> Self {
        Self {
            signatures: Vec::new(),
        }
    }
}

#[near]
impl Guestbook {
    pub fn sign(&mut self, message: String) {
        self.signatures.push(Signature {
            account_id: env::signer_account_id().to_string(),
            message,
            timestamp: env::block_timestamp(),
        });
    }

    pub fn get_signatures(&self, from_index: Option<u64>, limit: Option<u64>) -> Vec<Signature> {
        let from = from_index.unwrap_or(0) as usize;
        let limit = limit.unwrap_or(self.signatures.len() as u64) as usize;
        
        self.signatures.iter().skip(from).take(limit).cloned().collect()
    }

    pub fn get_signature_count(&self) -> u32 {
        self.signatures.len() as u32
    }
}
