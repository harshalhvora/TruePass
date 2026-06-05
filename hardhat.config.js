// truepass-project/blockchain/hardhat.config.js

import { defineConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox"; 

// Replace with your actual credentials
const AMOY_RPC_URL = "YOUR_POLYGON_AMOY_RPC_URL"; 
const PRIVATE_KEY = "YOUR_ORGANIZER_WALLET_PRIVATE_KEY"; 

export default defineConfig({
  solidity: "0.8.20",
  networks: {
    amoy: {
      // FIX: Must specify type for external networks in modern Hardhat
      type: "http", 
      url: AMOY_RPC_URL,
      accounts: [PRIVATE_KEY]
    }
  }
});