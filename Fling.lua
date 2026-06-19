<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Менеджер массовой рассылки сообщений</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        h1 {
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            background-color: white;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }
        input[type="checkbox"] {
            width: 20px;
            height: 20px;
        }
        button {
            padding: 10px 20px;
            margin: 10px 5px;
            font-size: 16px;
        }
        .controls {
            text-align: center;
            margin: 20px 0;
        }
        #log {
            margin-top: 20px;
            padding: 15px;
            background-color: #fff;
            border: 1px solid #ddd;
            max-height: 300px;
            overflow-y: auto;
            white-space: pre-wrap;
        }
    </style>
</head>
<body>
    <h1>Менеджер отправки сообщений</h1>
    
    <div class="controls">
        <button onclick="addRow()">Добавить получателя</button>
        <button onclick="startSending()">Запустить рассылку</button>
        <button onclick="clearLog()">Очистить лог</button>
    </div>

    <table id="messageTable">
        <thead>
            <tr>
                <th>Получатель (ID / Ник / Email / Телефон)</th>
                <th>Включить отправку</th>
                <th>Количество сообщений</th>
                <th>Текст сообщения</th>
                <th>Действия</th>
            </tr>
        </thead>
        <tbody>
            <!-- Строки добавляются динамически -->
        </tbody>
    </table>

    <div id="log">
        <strong>Лог выполнения:</strong><br>
        Готов к работе.
    </div>

    <script>
        let rowCounter = 0;

        function addRow() {
            const tbody = document.querySelector('#messageTable tbody');
            const row = document.createElement('tr');
            row.innerHTML = `
                <td><input type="text" id="recipient-${rowCounter}" placeholder="Например: @username или user@example.com"></td>
                <td style="text-align: center;"><input type="checkbox" id="enable-${rowCounter}" checked></td>
                <td><input type="number" id="count-${rowCounter}" value="1" min="1" style="width: 80px;"></td>
                <td><input type="text" id="text-${rowCounter}" placeholder="Введите текст сообщения" style="width: 100%;"></td>
                <td style="text-align: center;">
                    <button onclick="this.parentElement.parentElement.remove()">Удалить</button>
                </td>
            `;
            tbody.appendChild(row);
            rowCounter++;
        }

        // Добавляем одну строку по умолчанию
        window.onload = function() {
            addRow();
        };

        async function startSending() {
            const log = document.getElementById('log');
            log.innerHTML += '<br><strong>=== Запуск рассылки ===</strong><br>';

            const rows = document.querySelectorAll('#messageTable tbody tr');
            
            for (let i = 0; i < rows.length; i++) {
                const recipientInput = document.getElementById(`recipient-${i}`);
                const enableCheckbox = document.getElementById(`enable-${i}`);
                const countInput = document.getElementById(`count-${i}`);
                const textInput = document.getElementById(`text-${i}`);

                if (!recipientInput || !enableCheckbox || !countInput || !textInput) continue;

                if (!enableCheckbox.checked) {
                    log.innerHTML += `❌ Получатель ${recipientInput.value || '—'} — отключён<br>`;
                    continue;
                }

                const recipient = recipientInput.value.trim();
                const count = parseInt(countInput.value) || 1;
                const message = textInput.value.trim() || "Привет! Это тестовое сообщение.";

                if (!recipient) {
                    log.innerHTML += `⚠️ Пропущен получатель без указания адреса<br>`;
                    continue;
                }

                log.innerHTML += `▶️ Начинаем отправку ${count} сообщений для <b>${recipient}</b><br>`;

                // Здесь симуляция отправки
                for (let j = 0; j < count; j++) {
                    await new Promise(resolve => setTimeout(resolve, 800)); // имитация задержки
                    log.innerHTML += `   ✅ Сообщение ${j+1}/${count} отправлено для ${recipient}<br>`;
                }
            }

            log.innerHTML += '<strong>=== Рассылка завершена ===</strong><br>';
            log.scrollTop = log.scrollHeight;
        }

        function clearLog() {
            document.getElementById('log').innerHTML = '<strong>Лог выполнения:</strong><br>Очищено.';
        }

        // Пример предупреждения
        console.log("%cВнимание! Используйте этот скрипт только в соответствии с правилами платформы и законодательством.", "color: red; font-weight: bold");
    </script>

    <p style="text-align: center; margin-top: 30px; color: #666;">
        <strong>Важно:</strong> Этот скрипт — только интерфейс + симуляция. Для реальной отправки нужно подключить API конкретной платформы (Telegram Bot API, SMTP, WhatsApp Business API и т.д.).<br>
        Массовые рассылки могут нарушать правила сервисов и законы о спаме.
    </p>
</body>
</html>
