---
layout: portfolio-item
title: "private-ai-hub — приватний ШІ без зайвих обмежень (Venice AI, Ollama, OpenRouter)"
permalink: /portfolio/private-ai-hub/
lang: uk
lang_alt: /portfolio/private-ai-hub/
image: /portfolio/assets/images/private-ai-hub/hero-0900x0530.png
---

## Огляд

Приватний, незалежний ШІ для легальних бізнес-задач — без перестраховочних відмов і без витоку даних. Підбираю, порівнюю та запускаю: приватні API без логів або локальні open-weight моделі на вашому обладнанні.

---

## Що реалізовано

1. **Приватні API без логів:** підбір і порівняння `Venice AI` (моделі `glm-5-3-flash-uncensored`, `venice-uncensored-1-2`, `deepseek-v4-1-flash-uncensored`), маршрутизація через CCR / OpenRouter.
2. **Локальні open-weight моделі:** `Ollama / vLLM` на Mac (Apple Silicon) або GPU VPS — Qwen, DeepSeek, Mistral, Llama — з розрахунком VRAM (8 / 16 / 24+ ГБ) і ціни за 1M токенів.
3. **Діагностика фільтрів:** чим відрізняється поведінка веб-оболонки та прямого API.
4. **Тестування на реальних робочих сценаріях:** документи, веб, браузер, автоматизація, голосові та текстові пайплайни.
5. **Безпечне розмежування ролей браузерних агентів:** захист від prompt injection.

## Три способи роботи з Mac

Усі хмарні моделі працюють без завантаження на комп’ютер.

1. **Venice CLI:** запит вводиться в Terminal, відповідь повертає модель. Основна модель задається один раз, для інших є параметр `-m`.
2. **Claude Code через Claude Code Router (CCR):** звичний Claude Code з окремим профілем для Venice. Основна конфігурація Claude не змінюється, моделі перемикаються через `/model`, фактично використану модель видно в журналі запитів.
3. **Готовий шлюз компанії:** для тих, хто вже має шлюз із підтримкою Anthropic Messages, окремий файл налаштувань. Ключ Venice лишається на стороні шлюзу.

## Як виглядає інструкція запуску

Пишу її для людини без досвіду роботи з терміналом:

- вибір маршруту за тим, що хочеться зробити сьогодні;
- перевірка Node.js 22+ і npm, ключ із лімітом витрат, який зберігається в менеджері паролів;
- команди для копіювання (`veniceai-cli 2.1.0`, `claude-code-router 3.1.6`) і скриншоти кожного екрана налаштування;
- перевірка кожної моделі коротким запитом;
- таблиця типових помилок (`command not found`, `401`, `402`, `429`, `Connection refused`) і повернення до звичайного Claude.

### Приклад: екрани налаштування Venice в CCR

Крок 1. Вибір власного провайдера.

![Список провайдерів у Claude Code Router](/portfolio/assets/images/private-ai-hub/ccr-provider-1-630x266.png)

Крок 2. Назва та адреса API.

![Поля Name та API endpoint для Venice](/portfolio/assets/images/private-ai-hub/ccr-address-2-630x329.png)

Крок 3. Ключ API.

![Вибраний варіант API key та порожнє поле](/portfolio/assets/images/private-ai-hub/ccr-key-3-630x415.png)

Крок 4. Вибір моделей.

![Три моделі у колонці Added models](/portfolio/assets/images/private-ai-hub/ccr-models-4-950x454.png)

## Що ви отримуєте

- порівняльну матрицю;
- вибір основного та резервного стеку;
- покрокову інструкцію запуску на Mac / Linux / VPS.

## Архітектурна схема

![Архітектурна схема](/portfolio/assets/images/private-ai-hub/private-ai-hub-flow-uk-1-980x1110.png)

## Вартість (орієнтир)

- *Підбір і налаштування:* від 4750 UAH.

## Стек

`Venice AI` · `OpenRouter` · `CCR` · `Ollama` · `vLLM` · `Apple Silicon` · `GPU VPS`
