# Shared checks: the response headers every REST call carries, and the error envelope.
# Every other .hurl file repeats the three header assertions below on each request; copy this block
# into new tests. This file also runs as a test, so a change to either rule shows up here first.

# Headers on a success response
GET {{base_url}}/rest/module/getAllModules
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection

# Error envelope: HTTP 200, a JSON object with only errorMessage (unknown controller)
GET {{base_url}}/rest/nosuch/x/y
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" isString
