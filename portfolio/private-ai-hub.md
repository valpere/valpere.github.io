---
layout: portfolio-item
title: "private-ai-hub — Private AI Without Needless Restrictions (Venice AI, Ollama, OpenRouter)"
permalink: /portfolio/private-ai-hub/
image: /portfolio/assets/images/private-ai-hub/hero-0900x0530.png
---

## Overview

Private, independent AI for lawful business tasks, without over-cautious refusals and without data leaks. I select, compare and launch it: no-log private APIs or local open-weight models on your own hardware.

---

## What is delivered

1. **No-log private APIs:** selection and comparison of `Venice AI` (models `glm-5-3-flash-uncensored`, `venice-uncensored-1-2`, `deepseek-v4-1-flash-uncensored`), routing through CCR / OpenRouter.
2. **Local open-weight models:** `Ollama / vLLM` on a Mac (Apple Silicon) or a GPU VPS (Qwen, DeepSeek, Mistral, Llama), with VRAM sizing (8 / 16 / 24+ GB) and the price per 1M tokens.
3. **Filter diagnostics:** how the web interface and the direct API differ in behaviour.
4. **Tests on real work scenarios:** documents, web, browser, automation, voice and text pipelines.
5. **Safe role separation for browser agents:** protection against prompt injection.

## Three ways to work from a Mac

Cloud models run without being downloaded to the computer.

1. **Venice CLI:** type a request in Terminal and the model answers. The default model is set once; `-m` picks another.
2. **Claude Code through Claude Code Router (CCR):** the familiar Claude Code with a separate Venice profile. The main Claude configuration stays unchanged, models are switched with `/model`, and the request log shows which model actually answered.
3. **An existing company gateway:** for those who already have a gateway that supports Anthropic Messages, a separate settings file. The Venice key stays on the gateway side.

## What the launch guide looks like

Written for a person with no terminal experience:

- a route chosen by what you want to do today;
- a check for Node.js 22+ and npm, an API key with a spending limit kept in a password manager;
- copy-paste commands (`veniceai-cli 2.1.0`, `claude-code-router 3.1.6`) and a screenshot of each setup screen;
- a short test request for every model;
- a table of common errors (`command not found`, `401`, `402`, `429`, `Connection refused`) and the way back to regular Claude.

### Example: Venice setup screens in CCR

Step 1. Choose a custom provider.

![Provider list in Claude Code Router](/portfolio/assets/images/private-ai-hub/ccr-provider-1-630x266.png)

Step 2. Name and API address.

![Name and API endpoint fields for Venice](/portfolio/assets/images/private-ai-hub/ccr-address-2-630x329.png)

Step 3. API key.

![API key option selected with an empty field](/portfolio/assets/images/private-ai-hub/ccr-key-3-630x415.png)

Step 4. Pick the models.

![Three models in the Added models column](/portfolio/assets/images/private-ai-hub/ccr-models-4-950x454.png)

## What you get

- a comparison matrix;
- a choice of primary and backup stack;
- a step-by-step launch guide for Mac / Linux / VPS.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/private-ai-hub/private-ai-hub-flow-en-1-980x1110.png)

## Stack

`Venice AI` · `OpenRouter` · `CCR` · `Ollama` · `vLLM` · `Apple Silicon` · `GPU VPS`
