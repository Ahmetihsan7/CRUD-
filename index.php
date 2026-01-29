<?php
include('config/config.php');


$dsn = "mysql:host=$dbHost;dbname=$dbName;charset=UTF8";

try {
    
    $pdo = new PDO($dsn, $dbUser, $dbPass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = "SELECT  HAVE.Id,
                    HAVE.Rollercoaster,
                    HAVE.AmusementPark,
                    HAVE.Country,
                    HAVE.Topspeed,
                    HAVE.Height,
                    DATE_FORMAT(HAVE.YearOfConstruction, '%d-%m-%Y') AS YOFC
            FROM rollercoaster AS HAVE
            ORDER BY HAVE.Height DESC";

    $statement = $pdo->prepare($sql);
    $statement->execute();

    $result = $statement->fetchAll(PDO::FETCH_OBJ);


} catch (PDOException $e) {
    die("Fout bij databaseverbinding: " . $e->getMessage());
}
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>CRUD Basics</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container mt-3">

    <div class="row justify-content-center">
        <div class="col-12">
            <h3 class="text-center">Hoogste achtbanen van Europa</h3>
        </div>
    </div>

    <div class="row justify-content-center mt-3">
        <div class="col-12">

            <table class="table table-striped table-hover">
                <thead>
                <tr>
                    <th>Naam Achtbaan</th>
                    <th>Naam Pretpark</th>
                    <th>Land</th>
                    <th class="text-center">Topsnelheid (km/u)</th>
                    <th class="text-center">Hoogte (m)</th>
                    <th>Bouwjaar</th>
                </tr>
                </thead>
                <tbody>

                <?php foreach ($result as $rollercoaster): ?>
                    <tr>
                        <td><?= $rollercoaster->Rollercoaster; ?></td>
                        <td><?= $rollercoaster->AmusementPark; ?></td>
                        <td><?= $rollercoaster->Country; ?></td>
                        <td class="text-center"><?= $rollercoaster->Topspeed; ?></td>
                        <td class="text-center"><?= $rollercoaster->Height; ?></td>
                        <td><?= $rollercoaster->YOFC; ?></td>
                    </tr>
                <?php endforeach; ?>

                </tbody>
            </table>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>
</html>
