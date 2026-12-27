# Anthropic's Rattle for Beginners

Code for the course **Anthropic's Rattle for Beginners: Prove AI Code Is Correct** by Pritesh Mistry.

Rattle is a programming language from Anthropic. You write down what your code must do, and a machine proves that it always does it.

## Start here

1. Build Rattle. You need 64-bit Linux or Windows with WSL 2, an Intel or AMD processor with AVX2, about 32 GB of memory and 10 GB of free disk space. The build takes a few hours. All commands are in [rattle_commands.txt](resources/rattle_commands.txt).
2. Download this repo in Ubuntu and copy the programs into your Rattle folder:

   ```bash
   bash install.sh
   ```

3. Run the first program:

   ```bash
   cd ~/rattle/rattle/course/b_02_first
   bazel run :b_02_first
   ```

The first run can take a few minutes, because Rattle checks its standard library once.

## The programs

Every folder in `course` is one small project.

### Section 3: Contracts

| Folder | What it shows |
|---|---|
| [contracts_practice](course/contracts_practice) | The contracts from the practice lecture |

### Section 4: Hands-On Setup

| Folder | What it shows |
|---|---|
| [wallet_app](course/wallet_app) | Your first proof: take money out of a wallet |

### Section 5: Language Basics

| Folder | What it shows |
|---|---|
| [b_02_first](course/b_02_first) | What a program looks like |
| [b_03_variables](course/b_03_variables) | `let` and `mut` |
| [b_04_types](course/b_04_types) | Numbers, true/false and text |
| [b_05_functions](course/b_05_functions) | Input and output |
| [b_06_loops](course/b_06_loops) | `if`, `while` and `for` |
| [b_07_structs](course/b_07_structs) | Keep data together |
| [b_08_enums](course/b_08_enums) | Enums and `match` |
| [b_09_ownership](course/b_09_ownership) | One owner for every value |
| [b_10_borrowing](course/b_10_borrowing) | `&` and `&mut` |
| [b_11_practice](course/b_11_practice) | A small library program |

### Section 6: Live Coding with Contracts

| Folder | What it shows |
|---|---|
| [my_first](course/my_first) | Your own project with a contract |
| [cinema](course/cinema) | Book cinema seats safely |
| [cinema_call](course/cinema_call) | A call that is not allowed |
| [cinema_weak](course/cinema_weak) | A weak contract, and how to fix it |
| [visitors](course/visitors) | Overflow |
| [share_bill](course/share_bill) | Divide by zero |

### Section 7: Going Further

| Folder | What it shows |
|---|---|
| [saving_box](course/saving_box) | A loop with a proof |
| [saving_end](course/saving_end) | Prove that a loop ends |
| [percentage](course/percentage) | A type with a rule |
| [delivery](course/delivery) | A small proof by hand |

### Section 8: Verified Bank Account

| Folder | What it shows |
|---|---|
| [bank](course/bank) | Deposit, withdraw and transfer |
| [bank_broken](course/bank_broken) | Two mistakes that Rattle catches |

## Build and run

For most programs from Sections 4, 6 and 8:

```bash
cd ~/rattle/rattle/course/bank
bazel build :bank
~/rattle/rattle/bazel-bin/course/bank/bank; echo $?
```

The last number is the result of the program. The programs of Sections 3 and 7 only have functions, so you just build them. If the build passes, all contracts are proven.

## Try the mistakes

Many folders have a text file with a mistake from the video, for example `with_mistake.txt`. Copy its text into the file below, and build again:

| Folder | Copy it into |
|---|---|
| `saving_end` | `proofs/Invariants.antt` |
| `delivery` | `proofs/Lib.antt` |
| `contracts_practice`, `percentage` | `src/lib.rt` |
| All others | `src/main.rt` |

For `saving_box`, delete `proofs/Invariants.antt` to see the error from the video.

## More files

- [Symbols for contracts](resources/rattle_symbols.txt), to copy and paste
- [Commands to build Rattle](resources/rattle_commands.txt)
- [A request for an AI tool](resources/rattle_ai_prompt.txt) that writes code and proofs
- [Course outline](resources/course_outline.pdf)

## Good to know

Rattle is a research preview and can change, so a program may need a small update with a newer version. The programs were tested in December 2026.

This is an independent course and is not affiliated with Anthropic.
