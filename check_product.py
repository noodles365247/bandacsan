import urllib.request
import urllib.error
import sys

url = "http://localhost:8081/product/detail/23"

try:
    req = urllib.request.Request(url)
    with urllib.request.urlopen(req) as response:
        html = response.read().decode('utf-8')
        print(f"Status: {response.status}")
        print(f"Content Length: {len(html)}")
        
        # Check for CSS
        if 'site.css' in html:
            print("FOUND: site.css")
        else:
            print("MISSING: site.css")
            
        # Check for Bootstrap
        if 'bootstrap' in html:
            print("FOUND: bootstrap")
        else:
            print("MISSING: bootstrap")
            
        # Check for Decorator (look for something from main-decorator.jsp)
        if '<nav' in html or 'footer' in html:
            print("FOUND: Decorator elements (nav/footer)")
        else:
            print("MISSING: Decorator elements")
            
        # Print first 500 chars to see head
        print("-" * 20)
        print(html[:500])
        
except urllib.error.HTTPError as e:
    print(f"HTTP Error: {e.code}")
    print(e.read().decode('utf-8')[:500])
except Exception as e:
    print(f"Error: {e}")
