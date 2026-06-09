<?php
$link = mysqli_connect('localhost', 'root', '', 'test_db');
mysqli_set_charset($link, 'utf8');

$inputFile = $argv[1];
$invalidFile = 'invalid_rows.txt';

$fin = fopen($inputFile, 'r');
$fout = fopen($invalidFile, 'w');

$validCount = 0;
$invalidCount = 0;

while (($row = fgetcsv($fin, 0, ';')) !== false) {
    if (count($row) != 3) {
        fwrite($fout, implode(';', $row) . "\n");
        $invalidCount++;
        continue;
    }
    
    $item_id = (int)$row[0];
    $customer_id = (int)$row[1];
    $comment = mysqli_real_escape_string($link, $row[2]);
    
    if ($item_id <= 0 || $customer_id <= 0) {
        fwrite($fout, implode(';', $row) . "\n");
        $invalidCount++;
        continue;
    }
    
    $sql = "INSERT INTO orders (item_id, customer_id, comment, status, order_date) 
            VALUES ($item_id, $customer_id, '$comment', 'new', NOW())";
    
    if (mysqli_query($link, $sql)) {
        $validCount++;
    } else {
        fwrite($fout, implode(';', $row) . "\n");
        $invalidCount++;
    }
}

fclose($fin);
fclose($fout);
mysqli_close($link);

echo "OK: $validCount\n";
echo "ERROR: $invalidCount\n";