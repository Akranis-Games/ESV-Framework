Config = {}

-- Database Configuration
Config.Database = {
    type = 'mariadb', -- 'mariadb' or 'sqlite'
    connectionString = GetConvar('mysql_connection_string', 'mysql://user:password@localhost/esv?charset=utf8mb4'),
    sqlitePath = 'resources/[core]/esv-core/database/esv.db'
}

-- Framework Settings
Config.Framework = {
    identifier = 'license', -- 'license', 'steam', 'discord', etc.
    locale = 'de',
    enableDebug = false
}

-- Account Types
Config.Accounts = {
    {name = 'money', label = 'Bargeld', default = 5000},
    {name = 'bank', label = 'Bank', default = 0},
    {name = 'black_money', label = 'Schwarzgeld', default = 0}
}

-- Default Job
Config.DefaultJob = {
    name = 'unemployed',
    label = 'Arbeitslos',
    grade = 0,
    salary = 200
}


