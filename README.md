# Flutter Showcase App

⭐ Features

📱 Beautiful & responsive UI layouts

🧩 Reusable widget components

🌐 API integration examples

🔐 Authentication flow (optional)

📦 State management using Provider / GetX

🗂️ Clean & scalable folder structure

🎯 Follows best development practices

🚀 Getting Started

This project includes three flavors for different environments:

development

staging

production

You can run each flavor using IDE launch configs or the terminal.

▶️ Run from Terminal
# Development
flutter run --target lib/main_development.dart

# Staging
flutter run --target lib/main_staging.dart

# Production
flutter run --target lib/main_production.dart


✔ Works on both iOS and Android.

🧭 Launch Configuration
VSCode

File: .vscode/launch.json

{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Launch development",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_development.dart",
      "args": ["--target", "lib/main_development.dart"]
    },
    {
      "name": "Launch staging",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_staging.dart",
      "args": ["--target", "lib/main_staging.dart"]
    },
    {
      "name": "Launch production",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_production.dart",
      "args": ["--target", "lib/main_production.dart"]
    }
  ]
}

Android Studio

File: .idea/runConfigurations/development.xml

<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="development" type="FlutterRunConfigurationType" factoryName="Flutter">
    <option name="filePath" value="$PROJECT_DIR$/lib/main_development.dart" />
    <method v="2" />
  </configuration>
</component>


File: .idea/runConfigurations/staging.xml

<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="staging" type="FlutterRunConfigurationType" factoryName="Flutter">
    <option name="filePath" value="$PROJECT_DIR$/lib/main_staging.dart" />
    <method v="2" />
  </configuration>
</component>


File: .idea/runConfigurations/production.xml

<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="production" type="FlutterRunConfigurationType" factoryName="Flutter">
    <option name="filePath" value="$PROJECT_DIR$/lib/main_production.dart" />
    <method v="2" />
  </configuration>
</component>
