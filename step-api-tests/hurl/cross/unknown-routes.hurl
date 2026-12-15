# Cross-cutting: unknown controllers, methods and malformed REST paths
# Layers: contract (HTTP 200 JSON with errorMessage), golden values (generic message), error cases (this file is all error cases).

GET {{base_url}}/rest/nosuch/x/y
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" exists
header "step-language" == "en"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# Known controller, method outside the whitelist
GET {{base_url}}/rest/bible/nosuch/x
HTTP 200
[Asserts]
jsonpath "$.errorMessage" startsWith "An unexpected error has occurred."

# Controller with no method
GET {{base_url}}/rest/bible
HTTP 200
[Asserts]
jsonpath "$.errorMessage" startsWith "An unexpected error has occurred."

# Nothing after /rest/
GET {{base_url}}/rest/
HTTP 200
[Asserts]
jsonpath "$.errorMessage" startsWith "An unexpected error has occurred."
