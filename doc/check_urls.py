import requests

BASE_URL = "http://localhost:8080"

urls = [
    "/",
    "/products",
    "/product/detail/1",
    "/culture",
    "/login",
    "/register"
]

print(f"Checking URLs on {BASE_URL}...")

for url in urls:
    try:
        response = requests.get(BASE_URL + url)
        print(f"{url}: {response.status_code}")
        if response.status_code != 200:
            print(f"  -> Error content preview: {response.text[:200]}")
    except Exception as e:
        print(f"{url}: Failed to connect - {e}")
