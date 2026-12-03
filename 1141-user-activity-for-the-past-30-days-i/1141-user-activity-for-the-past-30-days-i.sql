select activity_date as day, count(distinct user_id) as active_users
from Activity where (activity_type = 'open_session' OR activity_type = 'end_session' or activity_type = 'scroll_down' or activity_type = 'send_message') and activity_date between '2019-06-28' and '2019-07-27' group by activity_date;

