-- 1. Find users whose name contains the sequence "am"
SELECT *
FROM `user_profiles`
WHERE `name` LIKE '%am%';

-- 2. Find the highest expense among Audi cars
SELECT MAX(`expenses`.`totalCost`) AS max_expense
FROM `expenses`
JOIN `cars` ON `expenses`.`carId` = `cars`.`id`
JOIN `car_brands` ON `cars`.`carBrandId` = `car_brands`.`id`
WHERE LOWER(`car_brands`.`title`) = 'audi';

-- 3. Find the number of models for AUDI and BMW brands
-- Return columns: count_models (number of models) and car_id (brand ID)
SELECT
    COUNT(`car_models`.`id`) AS count_models,
    `car_models`.`carBrandId` AS car_id
FROM `car_models`
JOIN `car_brands` ON `car_models`.`carBrandId` = `car_brands`.`id`
WHERE `car_brands`.`title` IN ('AUDI', 'BMW', 'Audi')
GROUP BY `car_models`.`carBrandId`;

-- 4. Find the number of owners by car brand and model
-- Return three columns: car_model, car_barnd, and user_count
SELECT
    `car_models`.`title` AS car_model,
    `car_brands`.`title` AS car_barnd,
    COUNT(DISTINCT `cars`.`userId`) AS user_count
FROM `cars`
JOIN `car_brands` ON `cars`.`carBrandId` = `car_brands`.`id`
JOIN `car_models` ON `cars`.`carModelId` = `car_models`.`id`
GROUP BY `cars`.`carBrandId`, `cars`.`carModelId`, `car_models`.`title`, `car_brands`.`title`;

-- 5. Find names of users who own at least one car
SELECT DISTINCT `user_profiles`.`name`
FROM `user_profiles`
JOIN `cars` ON `user_profiles`.`userId` = `cars`.`userId`;
