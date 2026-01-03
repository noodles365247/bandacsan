import urllib.request
import re

urls = [
    "http://localhost:8081/products",
    "http://localhost:8081/product/detail/23"
]

for url in urls:
    print(f"Checking {url}...")
    try:
        response = urllib.request.urlopen(url)
        print("Status: 200")
    except urllib.error.HTTPError as e:
        print(f"HTTP Error: {e.code}")
        content = e.read().decode('utf-8')
        # Extract content inside <pre> tags
        matches = re.findall(r'<pre>(.*?)</pre>', content, re.DOTALL)
        if matches:
            for match in matches:
                print("Exception found:")
                print(match.strip())
        else:
            print("No <pre> tag found. Dumping body snippet:")
            print(content[:5000])
    except Exception as e:
        print(f"Error: {e}")
