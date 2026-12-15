# timeline/getTimelineConfiguration: scale configuration
# Layers: contract (status, headers, JSON shape), golden values, error cases.
# requires-data: timeline

# contract and golden
GET {{base_url}}/rest/timeline/getTimelineConfiguration
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 3
jsonpath "$[0].scale" exists
jsonpath "$[0].description" exists
jsonpath "$[0].startTime" exists
jsonpath "$[0].endTime" exists
jsonpath "$[0].color" exists
jsonpath "$[0].magnify" exists
jsonpath "$" count == 3
jsonpath "$[0].scale" == "DECADE"
jsonpath "$[0].description" == "Pre-Pre-Exodus"
jsonpath "$[1].scale" == "YEAR"

# error: unexpected argument
GET {{base_url}}/rest/timeline/getTimelineConfiguration/extra
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
