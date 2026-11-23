# Cerberus

A portable, offline AI assistant that runs from a USB drive on **Windows, macOS and Linux**.
Plug it in, launch it, and chat with a local model. It can also read (never change) files, that you allow to index, on the
computer you plug it into and answer questions about them.

> **Status:** hobby project. Developed and tested on Linux and Windows using a Terminal and web GUI.
> The macOS build has been compiled but has had limited real-hardware testing (see *Known limitations*).

## Features
- **Local models via [Ollama](https://ollama.com):** Nothing leaves the computer unless you save it and send it out
- **Five default models/modes:** Speed (`llama3.2:1b`), Standard (`llama3.2:3b`), Coding (`qwen2.5-coder:3b`),Power (`qwen2.5:7b`), and Security (the same model as “Power” but with cyber security and pen testing in mind).
- **Original lettered menu** (default) simple terminal menu and chat box, a **full-screen terminal UI** (`--full`) with a dashed border and different look and menu system, and a **browser GUI** (`--web`).
- **Read-only file indexing** of text/code files plus PDF, DOCX, XLSX, PPTX, ODT/ODS/ODP, RTF and HTML.
  Keyword search, no OCR.
- **Optional encrypted saved index**, stored on the host computer (not the USB drive), never loaded
  without your passphrase.
- **Editable model list** (`data/models.json`) and a one-command model installer (`--pull`). with the ability to replace, delete, and add models from within Cerberus
- Chat uses your indexed files **by default** (nothing happens until you index something).
## Requirements
- A USB drive formatted **exFAT** (32 GB is enough; about 17 GB used). A USB 3.0 USB/SSD loads models much faster.
- 8 GB RAM minimum on the computers you plug into (the 7B model is tight at 8 GB).
- To build from source: **Go 1.22+**
