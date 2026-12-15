# notes/notes: placeholder notes endpoint (0 or 1 argument); state dependent, see README
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 0 args: pinned bug: Step caches the first request object in a singleton, so only the first call after a server start returns the demo notes and every later call returns the generic error; only the envelope (status, headers, JSON) is asserted  [pinned-bug]
GET {{base_url}}/rest/notes/notes
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" exists

# 1 arg: pinned bug: Step caches the first request object in a singleton, so only the first call after a server start returns the demo notes and every later call returns the generic error; only the envelope (status, headers, JSON) is asserted  [pinned-bug]
GET {{base_url}}/rest/notes/notes/abc
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" exists

# error: two arguments
GET {{base_url}}/rest/notes/notes/abc/def
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
