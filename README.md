# 🧮 Calculator in Solidity with Foundry
This project implements a smart calculator in Solidity with basic arithmetic operations: addition, subtraction, multiplication, and division, including access control for the division function.
The project includes unit tests and fuzzy tests using Foundry.

📜 Description
The Calculator contract provides four main functions:

addition(uint256 a, uint256 b) → Adds two numbers.

substraction(uint256 a, uint256 b) → Subtracts the second number from the first.

multiplier(uint256 a, uint256 b) → Multiplies two numbers.

division(uint256 a, uint256 b) → Divides the first number by the second (only callable by the admin).

Special rules:

Only the admin (the address that deploys the contract) can execute the division function.

Division by zero is not allowed and will revert.

🛠 Prerequisites
Make sure you have installed:

Foundry

📂 Project structure

├── src/
│   └── Calculator.sol        # Main contract
├── test/
│   └── Calculator.t.sol      # Unit and fuzzy tests
├── foundry.toml              # Foundry configuration
└── README.md                 # This file

🚀 Usage
1️⃣ Compile the contract
bash
forge build
2️⃣ Run the tests
bash
forge test forge test --match-test nameOfTheFunctionToBeTested -vvvv
For detailed logs:
forge test --match-test nameOfTheFunctionToBeTested -vvv
🧪 Testing
The project includes:

✅ Unit Testing
addition: Checks correct addition.

substraction: Checks correct subtraction.

multiplier: Checks correct multiplication.

division:

Ensures only the admin can use it.

Checks correct division

Tests division by zero (should revert).

🎲 Fuzzy Testing
division(uint256 a, uint256 b) is tested with random values to ensure robustness.

🔒 Access Control
The contract uses an onlyAdmin modifier to restrict access to the division function.
