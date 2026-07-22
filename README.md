# TartanBank Nightly Operations by Obed IMBAHAFI

## Quiz Result
See `quiz_result.png` : all four answers i got them correctly.

## Bash vs Python
in this project bash handles environment setup, file existence checks, and orchestration (`setup.sh`, `secure_creds.sh`, `run.sh`) because it's well suited to file system operations and chaining command-line tools. on the other hand Python handles the
account logic and business rules (`bank.py`, `process.py`) because it's better suited to structured data and object-oriented design.

## Hardest Part
To be honest, this was my first time working with Bash, so the integration part was challenging at the beginning. I was already comfortable with Python, but learning how to connect different scripts and understand how everything worked together took some time. The resources provided were really helpful, and I enjoyed exploring and troubleshooting along the way. Looking back, this was probably my favorite week of learning because I felt like I was gaining a new skill and becoming more confident with tools outside of Python.

## How to Run
```bash
git clone https://github.com/oobed25/msit-tartanbank-toolkit.git
cd msit-tartanbank-toolkit
chmod +x setup.sh secure_creds.sh run.sh quiz.sh
./setup.sh
./secure_creds.sh
./run.sh
```