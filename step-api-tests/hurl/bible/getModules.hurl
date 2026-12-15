# bible/getModules: modules grouped by language
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# allVersions=false returns no versions (pinned)  [pinned-bug]
GET {{base_url}}/rest/bible/getModules/false
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.versions" exists
jsonpath "$.versions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isString
jsonpath "$.languageName" exists
jsonpath "$.languageName" isString
jsonpath "$.versions" count == 0

# error: no argument
GET {{base_url}}/rest/bible/getModules
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
