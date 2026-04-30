import urllib.request, urllib.parse, re

def get_id(query):
    try:
        url = 'https://www.youtube.com/results?search_query=' + urllib.parse.quote(query)
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        html = urllib.request.urlopen(req).read().decode()
        ids = re.findall(r'watch\?v=([a-zA-Z0-9_-]{11})', html)
        if ids: return ids[0]
    except Exception as e: print(e)
    return 'dQw4w9WgXcQ'

queries = [
    'How to draw a dog for kids', 'Draw a butterfly kids', 'Draw a rainbow for kids', 'Easy origami for kids art', 'Art ideas for kids', 'Color mixing kids',
    'Ancient Rome for kids', 'Ancient Greece for kids', 'Dinosaurs for kids learning', 'history of space travel for kids', 'who was george washington for kids', 'ancient egypt for kids'
]

for q in queries:
    print(f'"{get_id(q)}", // {q}')
