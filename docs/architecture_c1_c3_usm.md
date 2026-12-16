# Архитектурный проект перезапуска Hibiki (Resonant Sanctuary)

> [!NOTE]
> Документ подготовлен на основе анализа существующей кодовой базы и утверждённых требований: гибридный режим (Offline-First + Cloud Sync), целевые платформы iOS и Android, полный пересмотр контура ML и пересборка приложения с нуля на базе масштабируемой архитектуры.

---

## 1. Архитектурные драйверы и ключевые принципы

```
┌────────────────────────────────────────────────────────────────────────┐
│                          КЛЮЧЕВЫЕ ДРАЙВЕРЫ                             │
│                                                                        │
│   [ Offline-First ]       [ On-Device ML ]       [ Seamless Sync ]     │
│   Все ключевые сценарии   Локальный анализ       Двусторонняя очередь  │
│   работают без интернета  голоса и стресса       изменений (Outbox)    │
│                                                                        │
│   [ Clean Architecture ]  [ Audio/DSP Parity ]   [ Cross-Platform ]    │
│   Строгое разделение слоёв Точный расчет MFCC    Android & iOS         │
│   и 100% тестируемость    Dart == Python Librosa с нативным UX         │
└────────────────────────────────────────────────────────────────────────┘
```

1. **Offline-First как фундамент**:
   - Локальная база данных ([Drift / SQLite]) является **Single Source of Truth** (SSOT).
   - Все операции пользователя (запись чек-ина, создание заметки, просмотр кэшированных практик, подсчёт текущей серии) происходят мгновенно локально.
   - Сетевой контур работает асинхронно в фоне через **Outbox Pattern** с гарантированной доставкой.
2. **Модульная Clean Architecture (Feature-First)**:
   - Разделение кода по фичам (`features/*`), внутри каждой — строгие слои:
     - `presentation/` (BLoC/Cubit, виджеты, локализация)
     - `domain/` (Use Cases / Interactors, Entities, Value Objects, интерфейсы репозиториев)
     - `data/` (DTO, реализации репозиториев, локальные и удаленные Data Sources, Mappers)
3. **Единый контур State Management**:
   - **BLoC / Cubit** (`flutter_bloc`) для предсказуемых однонаправленных потоков данных (`Event -> State`), высокой тестируемости и разделения бизнес-логики и UI.
4. **Пересмотр ML- и Audio-контура**:
   - Ликвидация расхождений между Python-пайплайном обучения и Dart-рантаймом (идентичные параметры STFT/Mel/MFCC, идентичная шкала логарифмирования dB и ортонормированное DCT-II).
   - Поддержка версионирования моделей и их **OTA-обновления** (Over-The-Air) с CDN без необходимости выпуска новой версии приложения в App Store / Google Play.

---

## 2. C4-модель: Уровень 1 — System Context (C1)

Диаграмма системного контекста определяет границы приложения Hibiki, его пользователей и внешние взаимодействующие системы.

```mermaid
graph TD
    User["Пользователь (Android / iOS)"]

    subgraph HibikiEcosystem["Экосистема Hibiki"]
        HibikiApp["Hibiki Mobile App (Flutter)<br/>• Локальный аудиозахват и DSP<br/>• On-Device ML инференс<br/>• Автономный дневник и стрик<br/>• Локальная БД (Drift)"]
        HibikiBackend["Hibiki Cloud Backend (REST / gRPC)<br/>• Auth & Account Management<br/>• Sync Engine (Conflict Resolution)<br/>• Streak Verification & Leaderboards<br/>• CMS практик и рекомендаций"]
        CDN["Storage & CDN (Cloudflare / S3 / GCS)<br/>• Каталог и веса ML-моделей (.tflite)<br/>• Файлы словарей меток (labels.txt)<br/>• Медиафайлы практик (аудиогиды, звуки)"]
    end

    AuthProviders["Внешние провайдеры Auth<br/>(Apple Sign-In, Google Sign-In)"]

    User -->|"Голосовые чекины, заметки, практики"| HibikiApp
    HibikiApp -->|"Синхронизация профиля, данных и стрика (HTTPS)"| HibikiBackend
    HibikiApp -->|"Загрузка обновлений ML-моделей и аудиоконтента"| CDN
    HibikiBackend -->|"Валидация OAuth токенов"| AuthProviders
    HibikiBackend -->|"Публикация новых версий моделей и контента"| CDN
```

---

## 3. C4-модель: Уровень 2 — Container (C2)

Диаграмма контейнеров отображает программные блоки внутри мобильного приложения и бэкенда, протоколы взаимодействия и хранилища данных.

```mermaid
graph TD
    subgraph MobileApp["Hibiki Mobile Application (Flutter)"]
        UI["UI Shell & Pages<br/>(Material 3 / Adaptive iOS)"]
        BlocLayer["State Management (BLoC / Cubit)<br/>• VoiceCheckinBloc<br/>• JournalBloc<br/>• PracticesBloc<br/>• HistoryBloc<br/>• SyncBloc"]
        DomainCore["Domain Use Cases & Repositories Contracts<br/>Чистая Dart-бизнес-логика"]
        
        subgraph LocalDataEngines["Локальные движки"]
            DriftDB[("Local Relational DB (Drift / SQLite)<br/>• Check-ins & Mood Records<br/>• Journal Entries<br/>• Outbox Sync Queue<br/>• Cached Practices")]
            SecureStore[("Secure Storage (KeyStore / Keychain)<br/>JWT, refresh tokens, encryption keys")]
            ModelStore[("App File Storage<br/>• Active voice_mood.tflite<br/>• labels.txt<br/>• Practice audio cache")]
        end

        subgraph AudioAndML["Аудио и ML-рантайм"]
            AudioRecorder["Audio Recorder Engine<br/>(16kHz 16-bit PCM WAV)"]
            DspExtractor["DSP Feature Extractor<br/>(STFT, Mel-Filterbank, MFCC-20)"]
            TfliteRuntime["TFLite Runtime (Interpreter)<br/>(voice_mood.tflite)"]
        end

        SyncEngine["Offline Sync Engine<br/>(Outbox Dispatcher, Connectivity Watcher)"]
    end

    subgraph BackendCloud["Hibiki Cloud Infrastructure"]
        APIGateway["API Gateway & Reverse Proxy"]
        AuthService["Auth & Identity Service"]
        SyncService["Sync & User Data Service"]
        ContentService["Practices & Content Service"]
        ModelService["ML Model Delivery Service"]
        CloudDB[("Cloud Database (PostgreSQL)")]
        BlobStorage[("S3 / CDN Object Storage")]
    end

    UI --> BlocLayer
    BlocLayer --> DomainCore
    DomainCore --> DriftDB
    DomainCore --> SecureStore
    DomainCore --> AudioRecorder
    AudioRecorder --> DspExtractor
    DspExtractor --> TfliteRuntime
    TfliteRuntime --> DomainCore

    DomainCore --> SyncEngine
    SyncEngine --> DriftDB
    SyncEngine --> APIGateway

    APIGateway --> AuthService
    APIGateway --> SyncService
    APIGateway --> ContentService
    APIGateway --> ModelService

    SyncService --> CloudDB
    AuthService --> CloudDB
    ContentService --> BlobStorage
    ModelService --> BlobStorage
```

---

## 4. C4-модель: Уровень 3 — Component (C3: Mobile Client)

Детализация мобильного клиента на уровне Clean Architecture компонентов.

```mermaid
graph LR
    subgraph PresentationLayer["Presentation Layer"]
        V_Listen["ListenView"]
        V_History["HistoryView"]
        V_Notes["NotesView"]
        V_Me["MeProfileView"]
        
        B_Voice["VoiceCheckinBloc"]
        B_Notes["JournalBloc"]
        B_Sync["SyncStatusCubit"]
        B_History["HistoryCalendarBloc"]
    end

    subgraph DomainLayer["Domain Layer (Use Cases)"]
        UC_Checkin["PerformVoiceCheckinUseCase"]
        UC_Journal["ManageJournalUseCase"]
        UC_Streak["CalculateStreakUseCase"]
        UC_Sync["ProcessOutboxQueueUseCase"]
        UC_ModelUpdate["CheckAndUpdateModelUseCase"]
        UC_Practices["GetAntiStressPracticesUseCase"]
    end

    subgraph DataLayer["Data Layer (Repositories & Sources)"]
        R_Checkin["MoodCheckinRepositoryImpl"]
        R_Journal["JournalRepositoryImpl"]
        R_Streak["StreakRepositoryImpl"]
        R_Practices["PracticesRepositoryImpl"]
        R_Model["MlModelRepositoryImpl"]
        R_Sync["SyncRepositoryImpl"]

        DS_Drift["AppDatabase (Drift DAO)"]
        DS_Secure["SecureTokenStorage"]
        DS_Network["RestClient (Dio with Retry & Interceptors)"]
        DS_FileSystem["ModelFileStorage"]
    end

    subgraph InfrastructureLayer["Infrastructure / Hardware & ML"]
        AudioDrv["AudioCaptureDriver"]
        DspEngine["DspFeatureExtractor (MFCC-20)"]
        TfliteDrv["TfliteClassifierDriver"]
        NetworkWatcher["ConnectivityObserver"]
    end

    %% Presentation to Domain
    V_Listen --> B_Voice
    V_Notes --> B_Notes
    V_History --> B_History
    V_Me --> B_Sync

    B_Voice --> UC_Checkin
    B_Notes --> UC_Journal
    B_History --> UC_Streak
    B_Sync --> UC_Sync

    %% Domain to Repositories
    UC_Checkin --> R_Checkin
    UC_Checkin --> AudioDrv
    UC_Checkin --> DspEngine
    UC_Checkin --> TfliteDrv

    UC_Journal --> R_Journal
    UC_Streak --> R_Streak
    UC_Sync --> R_Sync
    UC_ModelUpdate --> R_Model
    UC_Practices --> R_Practices

    %% Data layer connections
    R_Checkin --> DS_Drift
    R_Journal --> DS_Drift
    R_Journal --> R_Sync
    R_Checkin --> R_Sync
    R_Sync --> DS_Drift
    R_Sync --> DS_Network
    R_Model --> DS_FileSystem
    R_Model --> DS_Network
    R_Practices --> DS_Drift
    R_Practices --> DS_Network
    
    SyncEngineWatcher["Background Sync Timer / Connectivity"] --> UC_Sync
    NetworkWatcher --> SyncEngineWatcher
```

---

## 5. Модель оффлайн-синхронизации (Offline-First Data Flow)

Для обеспечения надежной работы без интернета и исключения потери данных внедряется **Outbox Pattern** поверх локальной реляционной БД:

```
[Пользователь]
     │
     ▼ (Создание/изменение чек-ина, заметки)
[Use Case] 
     │
     ├── 1. Запись в локальную таблицу (Drift: `journal_entries` / `mood_records`)
     │      (Статус: synced = false, updated_at = NOW)
     └── 2. Добавление задачи в таблицу (Drift: `outbox_sync_queue`)
            (Payload, Action: CREATE/UPDATE/DELETE, Retries: 0)
     │
     ▼
[UI моментально обновляется из Drift Stream (Reactivity)]
     │
     ▼
[Sync Engine / Worker] ─── Проверка сети (Connectivity)
     │
     ├── Если OFFLINE: задача остаётся в очереди, ожидая восстановления связи.
     │
     └── Если ONLINE:
            ├── Отправка пачки (Batch Push) на `POST /v1/sync/push`
            ├── Сервер применяет изменения (LWW - Last Write Wins по ISO timestamp + ID клиента)
            ├── Ответ сервера: список успешно принятых ID + серверная ревизия
            ├── Удаление обработанных задач из `outbox_sync_queue`
            └── Pull свежих данных с сервера (`GET /v1/sync/pull?since_revision=X`)
```

> [!IMPORTANT]
> **Синхронизация стрика**: локальный стрик рассчитывается мгновенно, чтобы пользователь видел фидбек без задержек. При выходе в сеть бэкенд валидирует временные метки всех чек-инов пользователя, исключает накрутки переводом системного времени и возвращает серверный официальный статус стрика и разблокированных достижений.

---

## 6. Пересмотр и модернизация ML-контура

Текущая проблема: ручная реализация в Dart (`AudioFeatureExtractor`) не совпадает по спектральным коэффициентам с `librosa.feature.mfcc`, что снижает реальную точность модели `voice_mood.tflite`.

### Стратегия модернизации:
1. **Унификация математики признаков (DSP Parity)**:
   - Шаг 1: фиксация эталонного WAV-файла и вывод дампа MFCC матриц из Python `librosa`.
   - Шаг 2: приведение Dart-функций к полному совпадению:
     - Оконная функция Hann с нормализацией.
     - Mel-фильтры по формуле Slaney с нормализацией по площади полос (`librosa` default: `norm='slaney'`).
     - Логарифмирование по амплитудной шкале в дБ: $10 \cdot \log_{10}(\max(\text{mel\_energy}, 10^{-10}))$.
     - Тип II DCT с ортонормированным масштабированием (`ortho`).
   - Шаг 3: автоматизированный Unit-тест в Flutter: прогон эталонного WAV через `AudioFeatureExtractor` и сравнение вектора признаков с эталоном из Python с погрешностью $\le 10^{-4}$.
2. **Оценка качества и пригодности сигнала**:
   - Детекция тишины (VAD — Voice Activity Detection на базе энергии фреймов).
   - Детекция клиппинга (перегрузки микрофона) и фонового шума (SNR).
   - Если голос не распознан, модель честно сообщает статус «Слишком шумно» или «Говорите ближе», а не выдаёт ложные эмоции.
3. **Over-The-Air (OTA) версионирование моделей**:
   - Метаданные модели содержат версию: `{"version": 2, "sample_rate": 16000, "features": "mfcc_20", "labels": ["calm", "joyful", "tense"]}`.
   - При наличии обновлений на CDN приложение фоново скачивает новый `.tflite` файл, валидирует его контрольную сумму (SHA-256) и переключает рантайм на новую версию без рестарта.

---

## 7. User Story Mapping (USM)

Карта пользовательских историй декомпозирует функционал на активности (User Activities), шаги (User Steps) и конкретные истории по релизам:
- **MVP (Iteration 1: Offline Core)** — пересобрать костяк приложения: чистая архитектура, Drift, переработанный DSP/ML, все 4 экрана работают автономно без заглушек, 100% локализация, тесты.
- **Iteration 2: Cloud Sync & Practices** — авторизация, полноценный бэкенд, Outbox-синхронизация, каталог антистресс-практик, серверный стрик.
- **Iteration 3: OTA ML & Advanced Experience** — динамическая доставка моделей, углубленная аналитика корреляций рефлексий и стресса, аудиоплеер практик с фоновым режимом.

| Активность (User Activity) | MVP (Iteration 1: Rock-Solid Offline Core) | Iteration 2 (Cloud Sync & Practices) | Iteration 3 (OTA ML & Advanced Insights) |
|---|---|---|---|
| **1. Онбординг и профиль** | • Локальный гостевой профиль<br/>• Выбор языка (RU/EN)<br/>• Настройка локальных уведомлений-напоминаний | • Регистрация/вход (Apple, Google, Email)<br/>• Привязка локальных данных к аккаунту<br/>• Редактирование профиля и аватара | • Настройка приватности и шифрования заметок<br/>• Экспорт данных архивом (JSON/PDF) |
| **2. Голосовой чек-ин (Listen)** | • Аудиозапись 3-5 сек (WAV 16kHz)<br/>• VAD/валидация микрофона и шума<br/>• Parity-MFCC + локальный TFLite<br/>• Расчет стресса и резонанса<br/>• Сохранение чек-ина в Drift | • Фоновая отправка анонимизированных фич на бэкенд (телеметрия)<br/>• Персонализированный подбор практик по результату чек-ина | • OTA-обновление модели без переустановки приложения<br/>• Поддержка расширенных спектрограмм/эмоций |
| **3. Антистресс-практики (Practices)** | • Встроенный базовый оффлайн-каталог практик (дыхание, бинауральные ритмы, заземление)<br/>• Интерактивный таймер дыхания (4-7-8, box breathing) | • Динамический каталог практик с сервера<br/>• Полноценный аудиоплеер с управлением треками<br/>• Кэширование аудио практик для оффлайн-доступа | • Персонализированные рекомендации на основе истории стресса<br/>• Фоновое воспроизведение и локскрин-виджет |
| **4. Дневник рефлексий (Notes)** | • Создание заметки с заголовком, текстом и «пульсом дня»<br/>• Мгновенное автосохранение в Drift<br/>• Редактирование и удаление (с подтверждением и свайпом)<br/>• Поиск и фильтрация заметок | • Двусторонняя синхронизация заметок (Outbox)<br/>• Разрешение конфликтов (версионирование) | • Богатый текст (Markdown/теги)<br/>• Привязка аудиозаписи чекина к заметке |
| **5. История и аналитика (History & Me)** | • Интерактивный календарь (Drift SSOT)<br/>• Детальная карточка выбранного дня при тапе<br/>• Точный локальный расчет стрика и уровней<br/>• График 7-дневного эмоционального баланса<br/>• Локальные достижения (milestones) | • Синхронизация и серверная верификация стрика<br/>• Облачные ачивки и история за все месяцы | • Корреляционный анализ (влияние практик и заметок на уровень стресса)<br/>• Интерактивные графики трендов месяца/года |
| **6. Синхронизация и системный контур** | • Локальная БД Drift с миграциями<br/>• Базовый DI (get_it / injectable)<br/>• Модульная архитектура (Feature-first)<br/>• Полное покрытие domain/data unit-тестами | • Фоновый Outbox Sync Worker<br/>• Обработка отсутствия сети и Retry Policy<br/>• Токены в SecureStorage | • Автоматическая проверка целостности локального кэша<br/>• Диагностика и логгер ошибок (Sentry) |

---

## 8. Предлагаемый план пошагового перезапуска

```mermaid
flowchart TD
    Step1["Этап 1: Фундамент и Core<br/>• Настройка Clean Architecture структуры<br/>• Drift DB (схемы таблиц + DAO)<br/>• Dependency Injection & AppConfig<br/>• Локализация и дизайн-система"]
    Step2["Этап 2: Audio & ML Parity<br/>• Пересборка DSP экстрактора (MFCC match librosa)<br/>• TFLite драйвер + валидатор качества аудио<br/>• Unit-тесты совпадения признаков с Python"]
    Step3["Этап 3: Фичи Offline Core (MVP)<br/>• Feature: Voice Check-in (Listen)<br/>• Feature: Journal (Notes)<br/>• Feature: History & Streak Calculator<br/>• Feature: Local Practices (дыхание и таймеры)<br/>• 100% ликвидация заглушек"]
    Step4["Этап 4: Backend & Outbox Sync<br/>• Разработка API контрактов OpenAPI<br/>• Outbox Sync Engine на клиенте<br/>• Авторизация и профиль пользователя"]
    Step5["Этап 5: OTA ML & Advanced Polish<br/>• Доставка моделей с CDN<br/>• Аудиоплеер практик<br/>• E2E-тестирование на Android & iOS"]

    Step1 --> Step2 --> Step3 --> Step4 --> Step5
```
