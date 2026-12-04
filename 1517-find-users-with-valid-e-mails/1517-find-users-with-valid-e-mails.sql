select user_id, name, mail from Users
where mail REGEXP '^[A-Za-z][a-z0-9A-Z_.-]*@leetcode\\.com$' and mail like binary '%@leetcode.com';