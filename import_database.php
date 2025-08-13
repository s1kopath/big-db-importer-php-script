<?php

if ($argc < 4) {
    echo "Usage: php import_database.php <host> <username> <database> <sql_file>\n";
    exit(1);
}

$host = $argv[1];
$username = $argv[2];
$database = $argv[3];
$sql_file = $argv[4];

// Prompt for password securely
echo "Enter MySQL password: ";
`stty -echo`;
$password = trim(fgets(STDIN));
`stty echo`;
echo "\n";

// Validate if the SQL file exists
if (!file_exists($sql_file)) {
    echo "Error: SQL file '$sql_file' does not exist\n";
    exit(1);
}

// Command to import the database
$command = sprintf(
    'mysql -h %s -u %s -p"%s" %s < %s',
    escapeshellarg($host),
    escapeshellarg($username),
    $password,
    escapeshellarg($database),
    escapeshellarg($sql_file)
);

echo "Importing database...\n";
$output = [];
$return_var = 0;
exec($command, $output, $return_var);

if ($return_var === 0) {
    echo "Database import completed successfully!\n";
} else {
    echo "Error importing database. Error code: $return_var\n";
    if (!empty($output)) {
        echo "Error details:\n" . implode("\n", $output) . "\n";
    }
}