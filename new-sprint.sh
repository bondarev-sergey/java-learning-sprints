#!/bin/bash
set -e # останавливать скрипт при любой ошибке

SPRINT_NUM=$1
SPRINT_NAME=$2

if [ -z "$SPRINT_NUM" ] || [ -z "$SPRINT_NAME" ]; then
  echo "Использование: ./new-sprint.sh 1 streams"
  exit 1
fi

ARTIFACT_ID="sprint-${SPRINT_NUM}-${SPRINT_NAME}"

mkdir -p sprints
cd sprints

if [ -d "$ARTIFACT_ID" ]; then
  echo "⚠️ Папка sprints/$ARTIFACT_ID уже существует. Удалите её или измените имя спринта."
  exit 1
fi

# Генерируем Maven-проект строго внутри sprints/
mvn archetype:generate \
  -DgroupId=com.example.sprint${SPRINT_NUM} \
  -DartifactId="${ARTIFACT_ID}" \
  -DarchetypeArtifactId=maven-archetype-quickstart \
  -DarchetypeVersion=1.5 \
  -DinteractiveMode=false

cd ..

git add .
git commit -m "feat: init sprint ${SPRINT_NUM}"
git tag "sprint-${SPRINT_NUM}"
echo "✅ Спринт создан и зафиксирован"
