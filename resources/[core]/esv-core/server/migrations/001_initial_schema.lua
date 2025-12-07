-- Initial Database Schema Migration

CreateThread(function()
    -- Users Table
    ESV.Database.Query([[
        CREATE TABLE IF NOT EXISTS `users` (
            `identifier` VARCHAR(60) NOT NULL,
            `accounts` LONGTEXT NULL,
            `group` VARCHAR(50) NULL DEFAULT 'user',
            `inventory` LONGTEXT NULL,
            `job` VARCHAR(50) NULL DEFAULT 'unemployed',
            `job_grade` INT NULL DEFAULT 0,
            `loadout` LONGTEXT NULL,
            `position` VARCHAR(255) NULL,
            `firstname` VARCHAR(50) NULL,
            `lastname` VARCHAR(50) NULL,
            `dateofbirth` VARCHAR(25) NULL,
            `sex` VARCHAR(10) NULL,
            `height` INT NULL,
            `skin` LONGTEXT NULL,
            `last_property` VARCHAR(255) NULL,
            `status` LONGTEXT NULL,
            `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            PRIMARY KEY (`identifier`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})

    -- Characters Table
    ESV.Database.Query([[
        CREATE TABLE IF NOT EXISTS `characters` (
            `id` INT AUTO_INCREMENT PRIMARY KEY,
            `identifier` VARCHAR(60) NOT NULL,
            `firstname` VARCHAR(50) NOT NULL,
            `lastname` VARCHAR(50) NOT NULL,
            `dateofbirth` VARCHAR(25) NULL,
            `sex` VARCHAR(10) NULL,
            `height` INT NULL,
            `skin` LONGTEXT NULL,
            `accounts` LONGTEXT NULL,
            `job` VARCHAR(50) NULL DEFAULT 'unemployed',
            `job_grade` INT NULL DEFAULT 0,
            `inventory` LONGTEXT NULL,
            `loadout` LONGTEXT NULL,
            `position` VARCHAR(255) NULL,
            `last_property` VARCHAR(255) NULL,
            `status` LONGTEXT NULL,
            `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            INDEX `identifier` (`identifier`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})

    -- Items Table
    ESV.Database.Query([[
        CREATE TABLE IF NOT EXISTS `items` (
            `name` VARCHAR(50) NOT NULL,
            `label` VARCHAR(50) NOT NULL,
            `weight` INT NULL DEFAULT 0,
            `rare` TINYINT(1) NULL DEFAULT 0,
            `can_remove` TINYINT(1) NULL DEFAULT 1,
            PRIMARY KEY (`name`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})

    -- Jobs Table
    ESV.Database.Query([[
        CREATE TABLE IF NOT EXISTS `jobs` (
            `name` VARCHAR(50) NOT NULL,
            `label` VARCHAR(50) NOT NULL,
            PRIMARY KEY (`name`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})

    -- Job Grades Table
    ESV.Database.Query([[
        CREATE TABLE IF NOT EXISTS `job_grades` (
            `id` INT AUTO_INCREMENT PRIMARY KEY,
            `job_name` VARCHAR(50) NOT NULL,
            `grade` INT NOT NULL,
            `name` VARCHAR(50) NOT NULL,
            `label` VARCHAR(50) NOT NULL,
            `salary` INT NOT NULL,
            `skin_male` LONGTEXT NULL,
            `skin_female` LONGTEXT NULL,
            INDEX `job_name` (`job_name`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})

    ESV.Utils.DebugPrint('Initial database schema created')
end)


