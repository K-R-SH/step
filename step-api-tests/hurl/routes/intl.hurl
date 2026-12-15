# Non-REST routes: /intl/*, /international/* (JavaScript language bundles)
# Layers: contract (status, content type), golden values (bundle defines the versions), error cases.

# Language bundle through /intl/en
GET {{base_url}}/intl/en
HTTP 200
[Asserts]
header "Content-Type" == "text/js;charset=UTF-8"
body startsWith "window.bibleVersions=[["
body contains "window.availLangs"
body contains "[\"KJV\",\"King James Version"

# Same bundle through /international/en and with a .js suffix
GET {{base_url}}/international/en.js
HTTP 200
[Asserts]
header "Content-Type" == "text/js;charset=UTF-8"
body startsWith "window.bibleVersions=[["

GET {{base_url}}/international/interactive.js
HTTP 200
[Asserts]
header "Content-Type" == "text/js;charset=UTF-8"
body startsWith "window.bibleVersions=[["

# Pinned: an unknown language code still returns the English bundle with HTTP 200
GET {{base_url}}/intl/zz
HTTP 200
[Asserts]
header "Content-Type" == "text/js;charset=UTF-8"
body startsWith "window.bibleVersions=[["

# Error case: a path outside the mapped routes is a container 404 (HTML), not a JSON error
GET {{base_url}}/intl2/en
HTTP 404
