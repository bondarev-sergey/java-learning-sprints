Учебный каталог спринтов по Java. Каждый спринт — независимый проект.

## 📁 Структура
| Спринт | Тема | Ссылка |
|--------|------|--------|
| `01-java-basics` | Основы языка | [→](sprints/sprint-1-concurrency) |
cat > README.md << 'EOF'
Учебный каталог спринтов по Java. Каждый спринт — независимый проект.

## 📁 Структура
| Спринт | Тема | Ссылка |
|--------|------|--------|
| `sprint-1-concurrency` | Java Core & Основы многопоточности | [→](sprints/sprint-1-concurrency) |


## 🚀 Запуск
```bash
cd sprints/<номер-спринта>
# Для Maven:
mvn clean compile exec:java -Dexec.mainClass="com.example.Main"
# Для чистого JDK:
javac -d out src/main/java/**/*.java && java -cp out com.example.Main
