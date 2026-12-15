# bible/getAllFeatures: every display option
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden
GET {{base_url}}/rest/bible/getAllFeatures
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 27
jsonpath "$[0].displayName" exists
jsonpath "$[0].key" exists
jsonpath "$[0].enabledByDefault" exists
jsonpath "$[0].key" == "HEADINGS"
jsonpath "$[1].key" == "VERSE_NUMBERS"
jsonpath "$[?(@.key=='INTERLINEAR')].displayName" == "INTERLINEAR"

# error: unexpected argument
GET {{base_url}}/rest/bible/getAllFeatures/extra
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
