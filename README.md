# Supermarket Billing and Management System

## Project Overview
A simple text-based Supermarket Billing and Management System developed using **8086 Assembly Language**. The program allows users to select products, enter quantities, calculate individual product costs, and generate a final bill.

## Features
- Displays a predefined list of products and prices.
- Allows users to select products using product IDs.
- Accepts product quantities (1–9).
- Calculates individual product costs.
- Maintains a running total.
- Displays the final payable amount.
- Validates user input.

## Products and Prices

| Product ID | Product | Price |
|---|---|---:|
| 1 | Milk | Rs. 50 |
| 2 | Bread | Rs. 30 |
| 3 | Eggs | Rs. 20 |
| 4 | Rice | Rs. 100 |
| 5 | Sugar | Rs. 80 |

## Technologies Used
- 8086 Assembly Language
- Turbo Assembler (TASM)
- Turbo Linker (TLINK)
- DOSBox

## How to Run

1. Open DOSBox.
2. Mount the TASM directory:

   `mount c c:\tasm`

3. Open the C drive:

   `c:`

4. Navigate to the BIN folder:

   `cd bin`

5. Set the assembler path:

   `path c:\bin`

6. Navigate to the project directory:

   `cd \coalproj`

7. Assemble the source code:

   `tasm main.asm`

8. Link the object file:

   `tlink main.obj`

9. Run the program:

   `main`

## How It Works
1. The program displays the available products.
2. The user enters a product ID.
3. The user enters the required quantity.
4. The program calculates the product cost.
5. The calculated cost is added to the total bill.
6. The user can select multiple products.
7. Entering `0` completes the billing process and displays the final total.

## Assembly Language Concepts Used
- Registers
- Memory variables
- Arithmetic instructions (`ADD`, `MUL`)
- Comparison instruction (`CMP`)
- Conditional jumps
- Procedures
- DOS interrupts (`INT 21H`)

## Project Information
**Course:** Computer Organization and Assembly Language (COAL)  
**Project Type:** End-Semester Academic Project
