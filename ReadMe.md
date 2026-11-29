Continental Buckshot

Name: Muhammad Hamza , Imtanan Nasir 
Roll No: 23I-5577,24I-5714
Course: Blockchain Technology
Network: Ethereum Sepolia Testnet

Introduction
Continental Buckshot is a John Wick themed turn-based roulette game built on the Ethereum Sepolia testnet. The main idea behind the project is to connect a MetaMask wallet, bet Continental Gold (CGLD) tokens into a vault smart contract, and play against The Adjudicator. Because the game is hosted on the blockchain, the stakes and payouts are handled by smart contracts instead of a normal server.

How the Game Works
There are a few main rules that make the game work properly. Firstly, before a match begins, the player puts down a stake in CGLD tokens which gets locked inside the BuckshotVault contract through the startMatch function. If the player wins the round, the settleMatch function sends back 1.8x of their original stake. Secondly, every round loads a hidden and shuffled mix of live and blank shells into the shotgun so neither side knows what is coming next. Thirdly, the damage and turns depend on what shell is fired. If a live shell hits anyone, it deals 34 HP damage and passes the turn. If a blank shell is fired at the opponent, it does 0 damage and passes the turn. On the other hand, if the player shoots themselves with a blank shell, they take 0 damage and get a free extra turn.

Deployed Contracts on Sepolia
ContGold (CGLD) Token: 0xea0705A39426A590CCd306E550bfe3Abfb897215
BuckshotVault Contract: 0x4F8143DbF5056D8E2B1b0CC0E454a5388DeE5e80

Folder Contents
- ContGold.sol: The ERC-20 token contract used for placing bets and receiving payouts.
- BuckshotVault.sol: The main game contract that holds the staked CGLD and sends out the 1.8x reward when a player wins.
- index.html: The frontend interface with the shotgun animations, game logic, and Web3 connection.
- README.txt: This guide explaining how the project works and how to run it.

What You Need to Run It
To run this project on your own machine, you need MetaMask installed in your browser and switched to the Sepolia test network with some SepoliaETH for gas fees and CGLD tokens for betting. You also need VS Code with the Live Server extension so you can open index.html on a local server.

How to Run a Match
1. Open the project folder in VS Code, right-click on index.html, and select Open with Live Server so it opens in your browser at 127.0.0.1:5500/index.html.
2. Click the Connect MetaMask button at the top right of the screen and approve the connection in your wallet.
3. Make sure the two deployed contract addresses listed above are pasted into the top input fields, then click Link Contracts. Once they are linked, your CGLD balance will show up on the screen.
4. Choose your character, type in the amount of CGLD you want to stake (for example 1), and select a shell loadout. Click Approve CGLD and confirm it in MetaMask so the vault is allowed to use your tokens.
5. Click Load & Rack Shells and confirm the startMatch transaction in MetaMask to lock your stake and begin the round.
6. Take turns choosing between Shoot Adjudicator and Shoot Self until someone drops to 0 HP. Once the match ends, confirm the final settleMatch transaction in MetaMask to close the round and collect your 1.8x CGLD payout if you won.

Verifying Transactions on Sepolia Etherscan
Every match leaves three transactions on Sepolia Etherscan which can be checked using your wallet address:
1. approve on ContGold, which gives the BuckshotVault contract permission to take your stake.
2. startMatch on BuckshotVault, which locks your CGLD stake and starts the game.
3. settleMatch on BuckshotVault, which finishes the match and transfers the 1.8x payout back to your wallet if you won.
