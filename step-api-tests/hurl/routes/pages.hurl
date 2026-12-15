# Non-REST routes: "/" (search page) and /index.jsp (redirect)
# Layers: contract (status, HTML), golden values (title pattern), error cases.

# Deep link with a version and reference (public domain text)
GET {{base_url}}/?q=version=KJV@reference=John.3
HTTP 200
[Asserts]
header "Content-Type" == "text/html;charset=UTF-8"
xpath "string(//title)" startsWith "Joh 3 | KJV | STEP | There was a man of the Pharisees"

# index.jsp redirects (pinned: the Location ends in "?null")
GET {{base_url}}/index.jsp
HTTP 301
[Asserts]
header "Location" matches "/\\?null$"
