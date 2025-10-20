create database bank_transaction;
use bank_transaction;
select * from transaction_data;
-- View the structure of the table
DESCRIBE transaction_data;

-- rename
ALTER TABLE transaction_data RENAME COLUMN `Transaction ID` TO transaction_id;
ALTER TABLE transaction_data RENAME COLUMN `Sender Account ID` TO sender_account_id;
ALTER TABLE transaction_data RENAME COLUMN `Receiver Account ID` TO receiver_account_id;
ALTER TABLE transaction_data RENAME COLUMN `Transaction Amount` TO transaction_amount;
ALTER TABLE transaction_data RENAME COLUMN `Transaction Type` TO transaction_type;
ALTER TABLE transaction_data RENAME COLUMN `Timestamp` TO timestamp;
ALTER TABLE transaction_data RENAME COLUMN `Transaction Status` TO transaction_status;
ALTER TABLE transaction_data RENAME COLUMN `Fraud Flag` TO fraud_flag;
ALTER TABLE transaction_data RENAME COLUMN `Geolocation (Latitude/Longitude)` TO geolocation;
ALTER TABLE transaction_data RENAME COLUMN `Device Used` TO device_used;
ALTER TABLE transaction_data RENAME COLUMN `Network Slice ID` TO network_slice_id;
ALTER TABLE transaction_data RENAME COLUMN `Latency (ms)` TO latency_ms;
ALTER TABLE transaction_data RENAME COLUMN `Slice Bandwidth (Mbps)` TO slice_bandwidth_mbps;
ALTER TABLE transaction_data RENAME COLUMN `PIN Code` TO pincode;


SELECT `Timestamp` FROM transaction_data LIMIT 5;
ALTER TABLE transaction_data
MODIFY COLUMN `timestamp` DATETIME;


set sql_safe_updates=0;

alter table transaction_data add column transaction_date date after timestamp;
alter table transaction_data add column transaction_time time after timestamp;

UPDATE transaction_data
SET 
  transaction_date = DATE(timestamp),
  transaction_time = TIME(timestamp);

ALTER TABLE transaction_data
DROP COLUMN geolocation;

-- Basic transaction amount stats
SELECT 
    MIN(transaction_amt) as min_amount,
    MAX(transaction_amt) as max_amount,
    ROUND(AVG(transaction_amt), 2) as avg_amount,
    COUNT(*) as total_count
FROM transaction_data;
# min_amount, max_amount, avg_amount, total_count
#51.89, 1497.76, 771.17, 1000


-- Count of each transaction type
SELECT 
    transaction_type,
    COUNT(*) as count
FROM transaction_data
GROUP BY transaction_type;
# transaction_type, count
#Deposit, 316
#Withdrawal, 310
#Transfer, 374


-- Transaction success rate
SELECT 
    transaction_status,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / 1000, 1) as percentage
FROM transaction_data
GROUP BY transaction_status;
# transaction_status, count, percentage
#Failed, 513, 51.3
#Success, 487, 48.7


-- Fraud flag distribution
SELECT 
    fraud_flag,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / 1000, 1) as percentage
FROM transaction_data
GROUP BY fraud_flag;
# fraud_flag, count, percentage
#True, 481, 48.1
#False, 519, 51.9


-- Relationship between fraud and success
SELECT 
    fraud_flag,
    transaction_status,
    COUNT(*) as count
FROM transaction_data
GROUP BY fraud_flag, transaction_status
ORDER BY fraud_flag, transaction_status;
# fraud_flag, transaction_status, count
#False, Failed, 263
#False, Success, 256
#True, Failed, 250
#True, Success, 231


-- Device type distribution
SELECT 
    device_used,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / 1000, 1) as percentage
FROM transaction_data
GROUP BY device_used;
# device_used, count, percentage
#Desktop, 479, 47.9
#Mobile, 521, 52.1


-- Success rate for each device type
SELECT 
    device_used,
    transaction_status,
    COUNT(*) as count
FROM transaction_data
GROUP BY device_used, transaction_status
ORDER BY device_used, transaction_status;
# device_used, transaction_status, count
#Desktop, Failed, 243
#Desktop, Success, 236
#Mobile, Failed, 270
#Mobile, Success, 251


-- Success rate by transaction type
SELECT 
    transaction_type,
    transaction_status,
    COUNT(*) as count
FROM transaction_data
GROUP BY transaction_type, transaction_status
ORDER BY transaction_type, transaction_status;
# transaction_type, transaction_status, count
#Deposit, Failed, 166
#Deposit, Success, 150
#Transfer, Failed, 182
#Transfer, Success, 192
#Withdrawal, Failed, 165
#Withdrawal, Success, 145


-- Count of transactions by network slice
SELECT 
    network_slice_id,
    COUNT(*) as count
FROM transaction_data
GROUP BY network_slice_id
ORDER BY count DESC;
# network_slice_id, count
#Slice2, 340
#Slice3, 337
#Slice1, 323


-- Success rate by network slice
SELECT 
    network_slice_id,
    transaction_status,
    COUNT(*) as count
FROM transaction_data
GROUP BY network_slice_id, transaction_status
ORDER BY network_slice_id, transaction_status;
# network_slice_id, transaction_status, count
#Slice1, Failed, 168
#Slice1, Success, 155
#Slice2, Failed, 175
#Slice2, Success, 165
#Slice3, Failed, 170
#Slice3, Success, 167


-- Transaction distribution by hour
SELECT 
    HOUR(transaction_time) as hour,
    COUNT(*) as count
FROM transaction_data
GROUP BY HOUR(transaction_time)
ORDER BY hour;
# hour, count
#10, 983
#11, 17


-- Minute-by-minute breakdown for 10 AM hour
SELECT 
    MINUTE(transaction_time) as minute,
    COUNT(*) as count
FROM transaction_data
WHERE HOUR(transaction_time) = 10
GROUP BY MINUTE(transaction_time)
ORDER BY minute;




-- Basic latency statistics
SELECT 
    MIN(latency_ms) as min_latency,
    MAX(latency_ms) as max_latency,
    ROUND(AVG(latency_ms), 1) as avg_latency,
    COUNT(CASE WHEN latency_ms > 200 THEN 1 END) as high_latency_count
FROM transaction_data;
# min_latency, max_latency, avg_latency, high_latency_count
#3, 20, 11.7, 0


-- Success rate by latency ranges
SELECT 
    CASE 
        WHEN latency_ms <= 10 THEN 'Low (≤10ms)'
        WHEN latency_ms <= 15 THEN 'Medium (11-15ms)'
        ELSE 'High (>15ms)'
    END as latency_group,
    COUNT(*) as count,
    SUM(CASE WHEN transaction_status = 'Success' THEN 1 ELSE 0 END) as success_count
FROM transaction_data
GROUP BY latency_group;
# latency_group, count, success_count
#Low (≤10ms), 435, 221
#Medium (11-15ms), 286, 138
#High (>15ms), 279, 128



-- Transaction count by pincode (top 10)
SELECT 
    pincode,
    COUNT(*) as count
FROM transaction_data
GROUP BY pincode
ORDER BY count DESC
LIMIT 10;
# pincode, count
#3751, 3
#8985, 2
#8039, 2
#9155, 23
#8375, 2
#4779, 2
#4347, 2
#4036, 2
#7119, 2
#9631, 2


-- Total unique pincodes
SELECT 
    COUNT(DISTINCT pincode) as unique_pincodes,
    MIN(pincode) as lowest_pincode,
    MAX(pincode) as highest_pincode
FROM transaction_data;
# unique_pincodes, lowest_pincode, highest_pincode
#948, 1000, 9999


-- How many accounts appear multiple times as senders
SELECT 
    'Multiple sends' as type,
    COUNT(*) as accounts_with_multiple_transactions
FROM (
    SELECT sender_acc_id, COUNT(*) as send_count
    FROM transaction_data 
    GROUP BY sender_acc_id 
    HAVING send_count > 1
) as multiple_senders;
# type, accounts_with_multiple_transactions
#Multiple sends, 6


-- Details of accounts with multiple sends
SELECT 
    sender_acc_id,
    COUNT(*) as transaction_count,
    SUM(CASE WHEN transaction_status = 'Success' THEN 1 ELSE 0 END) as successful_transactions,
    SUM(CASE WHEN fraud_flag = 'True' THEN 1 ELSE 0 END) as fraud_transactions
FROM transaction_data
GROUP BY sender_acc_id
HAVING COUNT(*) > 1
ORDER BY transaction_count DESC;
# sender_acc_id, transaction_count, successful_transactions, fraud_transactions
#ACC50985, 2, 1, 0
#ACC89865, 2, 0, 1
#ACC82828, 2, 0, 0
#ACC75741, 2, 0, 1
#ACC71245, 2, 1, 1
#ACC37810, 2, 2, 1


-- Bandwidth distribution and impact
SELECT 
    CASE 
        WHEN slice_bandwidth_mbps < 50 THEN 'Low (<50 Mbps)'
        WHEN slice_bandwidth_mbps < 100 THEN 'Medium (50-99 Mbps)'
        ELSE 'High (≥100 Mbps)'
    END as bandwidth_group,
    COUNT(*) as count,
    SUM(CASE WHEN transaction_status = 'Success' THEN 1 ELSE 0 END) as successful
FROM transaction_data
GROUP BY bandwidth_group;
# bandwidth_group, count, successful
#High (≥100 Mbps), 735, 366
#Medium (50-99 Mbps), 265, 121


-- Success rate by transaction amount ranges
SELECT 
    CASE 
        WHEN transaction_amt < 200 THEN 'Small (<200)'
        WHEN transaction_amt < 500 THEN 'Medium (200-499)'
        WHEN transaction_amt < 1000 THEN 'Large (500-999)'
        ELSE 'Very Large (≥1000)'
    END as amount_range,
    COUNT(*) as count,
    SUM(CASE WHEN transaction_status = 'Success' THEN 1 ELSE 0 END) as successful,
    SUM(CASE WHEN fraud_flag = 'True' THEN 1 ELSE 0 END) as fraud_count
FROM transaction_data
GROUP BY amount_range
ORDER BY MIN(transaction_amt);
# amount_range, count, successful, fraud_count
#Small (<200), 102, 44, 44
#Medium (200-499), 208, 95, 95
#Large (500-999), 353, 174, 179
#Very Large (≥1000), 337, 174, 163

