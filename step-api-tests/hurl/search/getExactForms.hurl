# search/getExactForms: exact word forms of a root
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# Greek forms of a stem
GET {{base_url}}/rest/search/getExactForms/agap/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 50
jsonpath "$[0].strongNumber" exists
jsonpath "$[0].matchingForm" exists
jsonpath "$[0].stepTransliteration" exists
jsonpath "$[0].gloss" exists
jsonpath "$[0].strongNumber" == "G0025"
jsonpath "$[0].gloss" == "to love"

# no match returns an empty list
GET {{base_url}}/rest/search/getExactForms/love/false
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 0
jsonpath "$" count == 0

# error: one argument only
GET {{base_url}}/rest/search/getExactForms/agap
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
