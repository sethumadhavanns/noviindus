# noviindus

lib/
│
├── core/                       # Core utilities, constants, error handling, network, etc.
│
├── data/                       # Data layer (models, datasources, repositories implementation)
│   ├── datasources/            # API services (remote/post)
│   ├── models/                 # Data models for JSON serialization
│   └── repositories/           # Implementations of repository interfaces
│
├── domain/                     # Domain layer (entities, repository interfaces, usecases)
│   ├── entities/               # Business entities
│   ├── repositories/           # Abstract interfaces for repositories
│   └── usecases/               # Business logic (interactors)
│
├── presentation/               # Presentation layer (UI, state management with Provider)
│   ├── providers/              # Provider classes (ChangeNotifier or equivalent)
│   ├── screens/                # Screen Widgets (otp_verified, category_list, home, my_feed)
│   ├── widgets/                # Reusable widgets & components
│   └── routes.dart             # App routes configuration
│
└── main.dart                   # App entry point
.
