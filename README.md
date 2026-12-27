# Anthropic's Rattle for Beginners

Code for the course **Anthropic's Rattle for Beginners: Prove AI Code Is Correct** by Pritesh Mistry.

Rattle is a programming language from Anthropic. You write down what your code must do, and a machine proves that it always does it.

## Start here

1. Build Rattle. You need 64-bit Linux or Windows with WSL 2, an Intel or AMD processor with AVX2, about 32 GB of memory and 10 GB of free disk space. The build takes a few hours. All commands are in [rattle_commands.txt](resources/rattle_commands.txt).
2. Download this repo in Ubuntu and copy the programs into your Rattle folder:

   ```bash
   git clone https://github.com/913165/rattle-for-beginners
   cd rattle-for-beginners
   bash install.sh
   ```

   All programs go into one folder, `~/rattle/rattle/course`, so the commands are the same as in the videos.

3. Run the first program:

   ```bash
   cd ~/rattle/rattle/course/b_02_first
   bazel run :b_02_first
   ```

The first run can take a few minutes, because Rattle checks its standard library once.

## Sections

Every section has its own folder, and every folder inside it is one small Rattle project.

| Folder | Section | Programs |
|---|---|---|
| [`section-03-contracts`](section-03-contracts) | Contracts | 1 |
| [`section-04-hands-on-setup`](section-04-hands-on-setup) | Hands-On Setup | 1 |
| [`section-05-language-basics`](section-05-language-basics) | Language Basics | 10 |
| [`section-06-live-coding-with-contracts`](section-06-live-coding-with-contracts) | Live Coding with Contracts | 6 |
| [`section-07-going-further`](section-07-going-further) | Going Further | 4 |
| [`section-08-verified-bank-account`](section-08-verified-bank-account) | Mini Project: A Verified Bank Account | 2 |
| [`section-10-advanced-topics`](section-10-advanced-topics) | Advanced Topics | 8 |

Sections 1, 2, 9 and 11 have no code. The number next to each program below is the lecture number inside the section.

## Section 3: Contracts

```
section-03-contracts/
└── contracts_practice/    07 Practice: Read Five Contracts
```

## Section 4: Hands-On Setup

```
section-04-hands-on-setup/
└── wallet_app/    04 Demo: A Proof That Passes and One That Fails
```

## Section 5: Language Basics

```
section-05-language-basics/
├── b_02_first/        02 What a Rattle Program Looks Like
├── b_03_variables/    03 Variables: let and mut
├── b_04_types/        04 Types: Numbers, True/False and Text
├── b_05_functions/    05 Functions: Input and Output
├── b_06_loops/        06 Decisions and Loops: if, while, for
├── b_07_structs/      07 Structs: Keep Data Together
├── b_08_enums/        08 Enums and match
├── b_09_ownership/    09 Ownership in Simple Words
├── b_10_borrowing/    10 Borrowing: & and &mut
└── b_11_practice/     11 Practice: Read a Small Program
```

## Section 6: Live Coding with Contracts

```
section-06-live-coding-with-contracts/
├── my_first/       02 Create Your Own Rattle Project
├── cinema/         03 Live: Book Cinema Seats Safely
├── cinema_call/    04 Live: A Call That Is Not Allowed
├── cinema_weak/    05 Live: Fix a Weak Contract
├── visitors/       07 Overflow and Divide by Zero (overflow)
└── share_bill/     07 Overflow and Divide by Zero (divide by zero)
```

## Section 7: Going Further

```
section-07-going-further/
├── saving_box/    03 Live: A Loop with a Proof
├── saving_end/    04 Proving That a Loop Ends
├── percentage/    05 Types with Rules: Invariants
└── delivery/      06 When Rattle Needs Your Help: Writing a Small Proof
```

## Section 8: Mini Project: A Verified Bank Account

```
section-08-verified-bank-account/
├── bank/           02 Live: Deposit, Withdraw and Transfer
└── bank_broken/    03 Live: Break It, and Let Rattle Catch It
```

## Section 10: Advanced Topics

```
section-10-advanced-topics/
├── tea_bill/       02 Contracts for Lists (Vec)
├── seat_swap/      03 Contracts with &mut: Before and After
├── chair_legs/     04 Recursion: Functions That Call Themselves
├── find_seat/      05 Searching a List, with a Proof
├── shop_prices/    06 Generics and Traits with Contracts
├── own_rule/       07 Reusing Proofs: Your Own Small Rules
├── two_sellers/    08 Threads Without Deadlocks
└── pay_bills/      09 Advanced Practice
```

## Build and run

For most programs from Sections 4, 6, 8 and 10:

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
| `delivery`, `own_rule` | `proofs/Lib.antt` |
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
