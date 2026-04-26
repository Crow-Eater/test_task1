# Capability Routing Prototype

Flutter-прототип для сценария capability-based routing с разными профилями
пользователей.

## Запуск

1. Установить зависимости:
   - `flutter pub get`
2. Запустить приложение:
   - `flutter run`
3. Запустить unit test:
   - `flutter test`

## Что реализовано

- 3 тестовых профиля:
  - `Speaker Free`
  - `Speaker Pro`
  - `Organizer Pro`
- Централизованная capability-модель в `AccessPolicy`.
- Защищённые роуты для экранов:
  - `Requests`
  - `Support`
  - `Advanced Search`
  - `Organizer Team`
- Единый routing guard через `go_router`.
- Отдельный `Access Denied` flow.
- Отдельный `Upgrade` flow с возвратом в запрошенный раздел.
- Переключение активного профиля на главном экране.
- Хранение активного профиля в `SharedPreferences`.
- Unit test на capability-логику.

## Как устроена capability-модель

- `UserProfile` содержит `role`, `plan` и `capabilities`.
- `AccessPolicy` хранит правила (`CapabilityRule`) и возвращает
  `AccessDecision`:
  - `allow`
  - `deny` c typed-моделью `DenialReason` (`requiresProPlan`,
    `roleRestricted`, `capabilityDisabled`)
- Вся проверка доступа централизована и не дублируется в экранах.

## Routing и denial flow

- Защищённые маршруты объявляются через единый helper `_guardedRoute`.
- Guard берёт текущий профиль из `ProfileCubit`, вычисляет доступ через
  `AccessPolicy` и:
  - пускает на экран, если доступ разрешён;
  - редиректит на `/denied`, если доступ запрещён.
- В `AccessDeniedScreen` показывается причина отказа и действие:
  - если причина плановая (`requiresProPlan`) — переход в `/upgrade`;
  - иначе — возврат на главный экран.

## Как развить дальше

- Добавить backend-синхронизацию профиля и capabilities.
- Вынести capability-правила в remote config или policy endpoint.
- Добавить больше unit/widget тестов на guard и UI-ветки denial/upgrade.
- Добавить аналитические события для denied/upgrade funnel.
