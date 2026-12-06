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
- 8 GB RAM minimum for the 1B/3B models
- Additional RAM for larger models
- USB 3.0 or SSD recommended formatted **exFAT**
- At least 32 GB storage
- Ollama engine for the target operating system

## Credits
- Ollama (MIT) runs the model
- dslipak/pdf (BSD 3-Clause, Copyright The Go Authors) reads PDF text. See THIRD-PARTY-NOTICES.md
- Built with Llama. (Llama 3.2 is licensed under the Llama 3.2 Community License, Copyright © Meta Platforms, Inc. All Rights Reserved.)
- Qwen2.5 by Alibaba Cloud.

