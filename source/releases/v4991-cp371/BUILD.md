# v4991 — воспроизводимая сборка исходного проекта (N388)

[Скачать комплект N388](https://github.com/Ahaozpj/VTLite-Reborn/releases/download/v4991-cp371/VTLite_Reborn_v4991_Source_Reconstruction_N388.zip). Комплект `VTLite_Reborn_v4991_Source_Reconstruction_N388.zip` подготовлен 6 декабря 2026 года. Размер: 11 697 190 байт. SHA-256: `67c21c04dca7a3698a9f5fa68b4473d21fb14fe0290425ccf509a1e07256c368`.

Это инструментарий локального восстановления редактируемого проекта Java + Smali, а не публикация всего унаследованного исходного кода VK. Архив содержит собственные модули, ранее опубликованные эталонные компоненты, сборочные скрипты, тесты, инструкции и контрольные списки. Полное дерево формируется локально из двух закреплённых публичных входов. APK нужен только на этапе восстановления дерева, не при последующей компиляции. Права на распространение всей сторонней реализации не установлены.

## Входные файлы

| Файл | SHA-256 |
| --- | --- |
| [Оригинальный ZIP VTLite 1.1.6](https://github.com/vtosters/lite/archive/refs/tags/v1.1.6-release.zip) | `ef1f68d1a3d3282841a622f62767fb6aa25e427ee3b82e9e6dc3c45b9a9df884` |
| [Публичный APK v4991 CP371](https://github.com/Ahaozpj/VTLite-Reborn/releases/download/v4991-cp371/VTLite_Reborn_v4991.apk) | `be4894494d05b4a366ff0d2e378010cc1fbf00ef836416a67ef1dc0e994a304a` |
| [baksmali 3.0.10](https://github.com/baksmali/smali/releases/download/3.0.10/baksmali-3.0.10-fat-release.jar) | `37ae4a41a8886e15c20b8362fa4250f96bbdb55e1a608199ad8b5dff068b588f` |
| [smali 3.0.10](https://github.com/baksmali/smali/releases/download/3.0.10/smali-3.0.10-fat-release.jar) | `32fa0e88a6c397b3922201adf5f3e534fbaed5a663c71d0c558c3ddce0af844a` |

Оба публичных входа были повторно скачаны с GitHub и проверены 6 декабря 2026 года.

## Восстановление и сборка

Linux x86_64, Python 3.11+, JDK 21, Java 17 для Gradle, Gradle 7.5.1, Android SDK platform 32, Android Build Tools 35.0.0. Из распакованного комплекта N388:

```sh
sha256sum -c SHA256SUMS
python3 bootstrap.py /path/to/lite-1.1.6-release.zip \
  /path/to/VTLite_Reborn_v4991.apk \
  /path/to/baksmali-3.0.10-fat-release.jar /path/to/new-project
```

Восстановление проверяет контрольные суммы и состав дерева. Настройте переменные `JAVA_HOME`, `REBORN_BUILD_JDK`, `REBORN_SMALI_TOOLS`, `REBORN_ANDROID_JAR`, `REBORN_D8_JAR`, `REBORN_BUILD_TOOLS`, `REBORN_EDIT_WORKSPACE`, `REBORN_EDIT_PLAN` согласно README внутри архива. Из восстановленного проекта:

```sh
python3 scripts/reborn/editable_project.py prepare "$REBORN_EDIT_WORKSPACE"
/path/to/gradle-7.5.1/bin/gradle --offline --no-daemon --console=plain assembleRebornCleanEditableUnsigned
```

Приватный ключ CP204 не входит в комплект. APK с другим сертификатом несовместим с обновлением уже установленных официальных сборок Reborn.

## Подтверждённая проверка

- 54 379 файлов восстановленного редактируемого дерева.
- 11/11 DEX-модулей и 41 680 канонических определений классов.
- 20 887 идентификаторов ресурсов; отсутствие изменений классов и значений ресурсов при чистой пересборке.
- 400 синтетических проверок конфиденциальности.
- Полный единый запуск Gradle: BUILD SUCCESSFUL, exit 0.
- SHA-256 неподписанной исходной сборки: `ca90f2c68b0d919fe026727e4fbcd77d88f6e751a54d01ea11ef7fc3fe2d23ac` (точное совпадение с N383).

N388 не меняет опубликованный APK CP371, не выпускает новый подписанный APK и не заявляет новое полевое тестирование. Проверка секретов по известным шаблонам не гарантирует отсутствия любых приватных данных или полного аудита сторонних логгеров. Свежий парольный вход и Android 16 в рамках исходной QA-сборки не подтверждены.

## Доступность

Проверенный [архив N388](https://github.com/Ahaozpj/VTLite-Reborn/releases/download/v4991-cp371/VTLite_Reborn_v4991_Source_Reconstruction_N388.zip) опубликован в [Assets релиза v4991-cp371](https://github.com/Ahaozpj/VTLite-Reborn/releases/tag/v4991-cp371). 6 декабря 2026 года размер и SHA-256 опубликованного файла сверены по метаданным GitHub Releases. Ранее опубликованные исходники и APK сохранены.

### N401 — обновление восстановления исходников

[Скачать N401 Public Source Upgrade](https://github.com/Ahaozpj/VTLite-Reborn/releases/download/v4991-cp371/VTLite_Reborn_v4991_N401_Public_Source_Upgrade.zip) (150 656 байт) — дополнение к N388, локально формирующее редактируемое дерево, совместимое с N400. SHA-256: `a1dd0ae107f7a0391efc82da9226d3f0a41a77e5896a7c895686a3b3cd3571bb`. Проверена самостоятельная офлайн-сборка из полученного дерева. Это не полный приватный архив N400 на 186,2 МБ: сторонние исходники и ресурсы восстанавливаются локально, закрытый Rust vendor и приватные отчёты исключены. APK сохранён без изменений.
