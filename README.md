# OpenClaw — Фреймворк для AI-агентов нового поколения

**OpenClaw** — это мощная экосистема для создания, управления и деплоя автономных AI-агентов. Проект объединяет лучшие практики агентских архитектур, позволяя интегрировать LLM (Gemini, OpenAI, Anthropic) в ежедневные рабочие процессы через популярные мессенджеры и командную строку.

## 🏗 Архитектура проекта (Mermaid)

```mermaid
graph TD
    User((Пользователь: Telegram/Discord/CLI)) --> Gateway[OpenClaw Gateway]
    Gateway --> Router[Маршрутизатор агентов]
    Router --> Gemini[Gemini 2.5 Flash]
    Router --> Anthropic[Anthropic/Claude]
    Router --> OpenAI[OpenAI/GPT]
    
    Gemini --> Skills[Навыки и Плагины]
    Gemini --> FS[Локальная файловая система]
    Gemini --> TUI[Терминальный интерфейс]

    subgraph "Управление"
        Gateway
        Router
    end

    subgraph "Исполнители (LLM)"
        Gemini
        Anthropic
        OpenAI
    end

    subgraph "Действия"
        Skills
        FS
        TUI
    end
```

## 🛠 Технологический стек

Проект построен на современном и производительном стеке технологий:

- **Core:** [Node.js](https://nodejs.org/) (версии 22+)
- **Language:** [TypeScript](https://www.typescriptlang.org/)
- **Integration:** [Express](https://expressjs.com/) (Gateway API)
- **AI Models:** Gemini 2.5, GPT-4, Claude 3.5 (через унифицированный интерфейс)
- **Messages:** [grammY](https://grammy.dev/) (Telegram), Discord.js
- **Validation:** [Zod](https://zod.dev/) & [TypeBox](https://github.com/sinclairzx81/typebox)
- **Tooling:** pnpm, Vitest (тестирование), Oxlint (линтинг)

## ⭐ Сложность проекта

**Сложность:** 🌕🌕🌕🌕🌕 (5 звезд — **Senior**)

Проект требует глубокого понимания:
- Агентских протоколов и Tool Calling.
- Асинхронной архитектуры на Node.js.
- Безопасного исполнения кода в песочницах.
- Сложной конфигурации провайдеров и маршрутизации сообщений.

## 🚀 Быстрый запуск

1. Склонируйте репозиторий.
2. Установите зависимости: `pnpm install`.
3. Настройте `openclaw.json` с вашими API-ключами.
4. Запустите проект: `pnpm start`.

---
*OpenClaw: Сделано для эффективной автоматизации и агентского будущего.*
