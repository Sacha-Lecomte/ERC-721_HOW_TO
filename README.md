# ERC-721 NFT Deployment Guide
In the context of the Blockchain and Distributed Technologies at the university of La Sapienza Roma, here is a tutorial to complete the task n°5 : coding and publishing your own ERC-721 NFT on the Sepolia Testnet.    
This guide have been written with the help of the github repository of the previous task (https://github.com/Ansijax/ERC-20_HOW_TO) and the scripts of the PreciousEzeigbo (https://github.com/PreciousEzeigbo/NFT-project)

---

## 📦 Prerequisites

Before starting, install **Foundry**, a fast and modern toolkit for Ethereum development:  
https://getfoundry.sh/

Foundry includes essential tools such as:

- **forge** → for building, testing, and deploying smart contracts  
- **cast** → for interacting with Ethereum networks from the command line  

You will also need:

- A **MetaMask wallet** to hold your testnet Ether and manage your keys  
- Some **Sepolia test ETH** to pay for deployment gas fees  
- An **Etherscan API key** to verify your smart contract’s source code
- A **Pinata account** to publish files on IPFS network for free

---

## 🚀 1. Create a New Foundry Project
To begin, create a new Foundry project using:

```
forge init <PROJECT_NAME>
```

This command generates a clean folder structure containing:

- a `src/` directory for your Solidity contracts  
- a `test/` directory for automated tests  
- configuration files already prepared for use with Foundry 

---

## 📥 2. Clone the ERC-721 Template and install dependencies
Clone the repository containing the example ERC-721 implementation:

```
git clone git@github.com:Sacha-Lecomte/ERC-721_HOW_TO.git
```

After the repository is downloaded, locate the `ERC-721.sol` file and move it into your Foundry project’s `src/` directory.

Install the openzepplin dependencie to follow the ERC-721 standard :
```
forge install openzeppelin/openzeppelin-contracts@v5.7.0 --no-commit
```

This file contains a ready-to-use ERC-721 NFT template that you will customize.
Placing it inside `src/` ensures that Foundry can compile it correctly when you run build or deployment commands.

---

## ✏️ 3. Customize the ERC-721 Contract
Open the ERC-721.sol file and modify it to match the characteristics of your token.
You will need to update:

- The name of the contract (currently "MyFirstNFTContract")
- The name of the collection of your NFT (currently "CollectionName")
- The symbol of your NFT (currently "SYM")

---

## 🛠 4. Build the Project
Compile your project using:

```
forge build
```

This command will:

- Analyze your smart contract code  
- Compile it using Foundry’s integrated Solidity compiler  
- Notify you about any errors or warnings  

A successful build indicates that your contract is syntactically correct and ready for deployment.  
If error messages appear, review the contract carefully and ensure Solidity versions and imports match your setup.


---

## 🌐 5. Prepare for Deployment on Sepolia

Before deploying, complete these setup steps:

### Enable Testnets in MetaMask
By default, MetaMask hides test networks.  
Enable them following this guide:  
https://support.metamask.io/it/configure/networks/how-to-view-testnets-in-metamask/

### Obtain Sepolia Test ETH
Sepolia ETH is required to pay for gas fees during deployment.  
You can request test ETH from faucets such as:
- https://cloud.google.com/application/web3/faucet/ethereum/sepolia
- https://sepolia-faucet.pk910.de/  
- or any other trusted Sepolia faucet

Typically, receiving a small amount (0.05 Sepolia ETH) is enough for this task.

### Retrieve Your Private Key
You will need your private key so that `forge` can sign the deployment transaction:  
https://support.metamask.io/it/configure/accounts/how-to-export-an-accounts-private-key/

This key authorizes deployments from your wallet address.  
Keep it secure and **use only testnet accounts** for development.

---

## 🚢 6. Deploy the ERC-721 Token
Deploy your custom token to the Sepolia Testnet using:

```
forge create src/<CONTRACT_FILE_NAME>:<CONTRACT_CLASS_NAME> --rpc-url https://ethereum-sepolia-rpc.publicnode.com --private-key <YOUR_PRIVATE_KEY> --broadcast
```

During deployment:

- Foundry will compile (if needed) and prepare the contract bytecode  
- The transaction will be sent to the Sepolia network  
- Your wallet address will become the owner and initial token holder  

Once the deployment completes, Foundry will display your ETH address, your **token contract address** ("Deployed to:"), and the hash of the token's first transaction.  
The token contract address uniquely identifies your token on the blockchain.

---

## 🔍 7. Verify the Contract on Etherscan

Verifying your contract allows anyone to read your source code directly from Etherscan, increasing transparency and making interactions easier.

### Before verification, you must obtain an Etherscan API Key

- Create an account on Etherscan: https://etherscan.io/register
- Go to **My Profile** -> **API Dashboard**
- Press **+ Add** and create an API Key Token, then copy it.

Use this command:

```bash
forge verify-contract --rpc-url https://ethereum-sepolia-rpc.publicnode.com --etherscan-api-key <ETHERSCAN_API_KEY> <TOKEN_ADDRESS> src/<CONTRACT_FILE_NAME>:<CONTRACT_CLASS_NAME>
```

After verification, your source code and ABI will appear on:  
https://sepolia.etherscan.io/

This step is highly recommended, especially if you intend to share your token or develop applications around it.

---

## 💾 8. Get a free access to IPFS, upload a picture and a metadata file

Create a free account on Pinata : https://pinata.cloud/

<img width="1522" height="686" alt="image" src="https://github.com/user-attachments/assets/19c6b481-c554-4884-a275-a6aa442f0328" />

Once in the interface, click on the button "Add" in the upper right corner, an upload a picture for which you hold the rights.
Save the CID of this picture.
*Tip: choose a small image; the larger the image, the longer it will take to download via IPFS.*

When you copy this git repository, you have also download the file 1.json, we will use it to attach some metadata to your first NFT.
You will need to update:

- The name (currently "My First NFT")
- The description (currently also "My First NFT")
- The image (currently pointing to my photo) : change the CID by the one of your own picture

All done ? Now you can upload this json script on Pinata, and save the new CID.

*If you want to create another NFT, I invite you to copy the 1.json template and modify it to create 2.json*

---

## 🎨 9. Create your NFT

On Etherscan :
- Search for the address of your smart contract.
- Click on "Contract", and then "Write contract" :

<img width="1521" height="682" alt="image" src="https://github.com/user-attachments/assets/2d51a552-ab2e-475b-9b5a-44be8861bc26" />   
<br/><br/>

- Search the method "MintNft", click on it and choose a tokenURI with the format "ipfs://CID" (the one of the previous script you uploaded) :

<img width="1517" height="678" alt="image" src="https://github.com/user-attachments/assets/5dabf291-ee0c-4d2b-ab3e-7bcb0cdf4b93" />   
<br/><br/>

- Approve the transaction :

<img width="1535" height="698" alt="image" src="https://github.com/user-attachments/assets/8727bb72-1b56-4ec3-a855-48ebf3864ac0" />   
<br/><br/>

---

## 10. Observe you NFT

You have just finished to create your first NFT and you can find it in your Metamask Wallet !    
...But the NFT image is not showing up in your MetaMask wallet.    

### Why ?
The picture cannot be load because Metamask use OpenSea *(an NFT marketplace)* to fetch the metadata of an NFT, and that OpenSea has stopped to support its operations on the testnet like Sepolia.

### How to ckeck the URI of you NFT ?

* Return to your contract on Etherscan and access to the "Read Contract" part :
<img width="1518" height="682" alt="image" src="https://github.com/user-attachments/assets/8975bdc9-184f-4300-9c21-844333317731" />
<br/><br/>

* Search the tokenURI function, enter the ID of your NFT (if you followed this guide, it's 1), and you can see the URI you add :
<img width="1512" height="677" alt="image" src="https://github.com/user-attachments/assets/518068e2-de16-4ec0-9da4-2372443e0165" />
<br/><br/>

Bravo you have just finished this task!
