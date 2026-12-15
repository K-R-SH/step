# timeline/getEventsInPeriod: timelines between two years
# Layers: contract (status, headers, JSON shape), golden values, error cases.
# requires-data: timeline

# contract and golden
GET {{base_url}}/rest/timeline/getEventsInPeriod/-1000/-900
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 1
jsonpath "$[0].dateTimeFormat" exists
jsonpath "$[0].events" exists
jsonpath "$[0].id" exists
jsonpath "$[0].title" exists
jsonpath "$[0].description" exists
jsonpath "$[0].focus_date" exists
jsonpath "$[0].initial_lane_height" exists
jsonpath "$[0].legend" exists
jsonpath "$[0].id" == "bible-history"
jsonpath "$[0].title" == "A History of the Bible"

# error: one argument only
GET {{base_url}}/rest/timeline/getEventsInPeriod/-1000
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
