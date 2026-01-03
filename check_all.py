import urllib.request
import urllib.error

urls = [
    "http://localhost:8081/",
    "http://localhost:8081/login",
    "http://localhost:8081/register",
    "http://localhost:8081/products",
    "http://localhost:8081/product/detail/23",
    "http://localhost:8081/resources/css/site.css"
]

def check_url(url):
    print(f"Checking {url}...")
    try:
        with urllib.request.urlopen(url) as response:
            html_content = response.read().decode('utf-8')

            if url.endswith('.css'):
                print(f"  Status: {response.status}")
                if response.status == 200:
                     print("  CSS File Access: OK")
                else:
                     print("  CSS File Access: FAILED")
                print("-" * 20)
                return

            print(f"  Status: {response.status}")
            try:
                from bs4 import BeautifulSoup
                soup = BeautifulSoup(html_content, 'html.parser')
                if "site.css" in html_content:
                    print("  CSS: Found site.css")
                else:
                    print("  CSS: MISSING site.css")
                
                if "bootstrap" in html_content.lower():
                    print("  CSS: Found bootstrap")
                else:
                    print("  CSS: MISSING bootstrap")
            except Exception as e:
                print(f"  Error: {e}")
                
    except urllib.error.HTTPError as e:
        print(f"  HTTP Error: {e.code}")
        try:
            error_content = e.read().decode('utf-8')
            print("  Error Content Snippet:")
            # Find pre tag content
            import re
            match = re.search(r'<pre>(.*?)</pre>', error_content, re.DOTALL)
            if match:
                print(match.group(1).strip())
            else:
                print(error_content[:1000]) # Print first 1000 chars
        except:
            pass
    except Exception as e:
        print(f"  Error: {e}")
    print("-" * 20)

for url in urls:
    check_url(url)
