# timeline/getEventsFromReference: timeline events for a reference
# Layers: contract (status, headers, JSON shape), golden values, error cases.
# requires-data: timeline

# contract and golden
GET {{base_url}}/rest/timeline/getEventsFromReference/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.dateTimeFormat" exists
jsonpath "$.dateTimeFormat" isString
jsonpath "$.events" exists
jsonpath "$.events" isCollection
jsonpath "$.suggestedDate" exists
jsonpath "$.suggestedDate" isString
jsonpath "$.id" exists
jsonpath "$.id" isString
jsonpath "$.title" exists
jsonpath "$.title" isString
jsonpath "$.description" exists
jsonpath "$.description" isString
jsonpath "$.focus_date" exists
jsonpath "$.focus_date" isString
jsonpath "$.initial_lane_height" exists
jsonpath "$.initial_lane_height" isInteger
jsonpath "$.legend" exists
jsonpath "$.legend" isCollection
jsonpath "$.dateTimeFormat" == "iso8601"
jsonpath "$.events" isCollection
jsonpath "$.events[?(@.eventId=='E_JES14')].title" == "End of John's Ministry and the beginning of Jesus's."

# error: no argument
GET {{base_url}}/rest/timeline/getEventsFromReference
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
