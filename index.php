<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>База ВАЗ</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>База автомобилей ВАЗ</h1>
        
        <div class="search-box">
            <form method="GET" action="">
                <input type="text" name="model" id="searchInput" placeholder="Модель (ВАЗ-2109)">
                <button type="submit">Найти</button>
            </form>
        </div>

        <div id="result" class="result-section">
            <?php
            if (isset($_GET['model'])) {
                require_once 'config.php';
                
                $model = strtolower(trim($_GET['model']));
                
                if (!empty($model)) {
                    $stmt = $pdo->prepare("SELECT * FROM cars WHERE model_key = ?");
                    $stmt->execute([$model]);
                    $car = $stmt->fetch(PDO::FETCH_ASSOC);
                    
                    if ($car) {
                        echo '
                        <div class="car-info">
                            <img src="' . htmlspecialchars($car['image_path']) . '" class="car-image">
                            <div>
                                <h2>' . htmlspecialchars($car['name']) . '</h2>
                                <div class="spec">Дата начала производства: ' . htmlspecialchars($car['production_date']) . '</div>
                                <div class="spec">Годы выпуска: ' . htmlspecialchars($car['release_period']) . '</div>
                                <div class="spec">Двигатель: ' . htmlspecialchars($car['engine']) . '</div>
                                <div class="spec">КПП: ' . htmlspecialchars($car['transmission']) . '</div>
                                <div class="spec">Привод: ' . htmlspecialchars($car['drive_type']) . '</div>
                                <div class="spec">Максимальная скорость: ' . htmlspecialchars($car['max_speed']) . '</div>
                                <div class="spec">Продано: ' . htmlspecialchars($car['sold_count']) . '</div>
                            </div>
                        </div>';
                    } else {
                        echo '<p>Не найдено</p>';
                    }
                } else {
                    echo '<p>Введите модель</p>';
                }
            }
            ?>
        </div>
    </div>
</body>
</html>