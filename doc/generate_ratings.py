import random
import datetime

# Configuration
NUM_PRODUCTS = 20  # Assuming 20 products for now
NUM_USERS = 5      # Assuming 5 users (id 1 to 5)
REVIEWS_PER_PRODUCT = 20

comments = [
    "Sản phẩm tuyệt vời, rất ngon!",
    "Đóng gói cẩn thận, giao hàng nhanh.",
    "Hương vị đậm đà, đúng chuẩn quê hương.",
    "Sẽ ủng hộ shop dài dài.",
    "Hơi ngọt so với khẩu vị của mình, nhưng vẫn ok.",
    "Giá cả hợp lý, chất lượng tốt.",
    "Mua làm quà biếu rất sang trọng.",
    "Đặc sản chuẩn vị, rất thích.",
    "Không ngon như mong đợi.",
    "Rất đáng tiền, 5 sao!",
    "Shop tư vấn nhiệt tình.",
    "Giao hàng hơi chậm nhưng bánh ngon.",
    "Ăn một lần nhớ mãi.",
    "Sản phẩm mới, date xa.",
    "Tuyệt vời!",
    "Good quality!",
    "Delicious!",
    "Ok la.",
    "Mọi người nên mua nhé.",
    "Chất lượng tạm ổn."
]

sql_statements = []
sql_statements.append("INSERT INTO ratings (stars, comment, created_at, product_id, user_id) VALUES")

values = []
for prod_id in range(1, NUM_PRODUCTS + 1):
    for _ in range(REVIEWS_PER_PRODUCT):
        stars = random.choices([3, 4, 5], weights=[1, 4, 5], k=1)[0]
        comment = random.choice(comments)
        user_id = random.randint(1, NUM_USERS)
        
        # Random date within last 1 year
        days_offset = random.randint(0, 365)
        date = datetime.date.today() - datetime.timedelta(days=days_offset)
        # LocalDateTime format: YYYY-MM-DD HH:MM:SS
        date_str = date.strftime("%Y-%m-%d 12:00:00")
        
        values.append(f"({stars}, '{comment}', '{date_str}', {prod_id}, {user_id})")

sql_statements.append(",\n".join(values) + ";")

with open('d:/desktop/bandacsan/doc/insert_ratings.sql', 'w', encoding='utf-8') as f:
    f.write("\n".join(sql_statements))

print("SQL script generated at d:/desktop/bandacsan/doc/insert_ratings.sql")
