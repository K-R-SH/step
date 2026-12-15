# timeline/getEventInformation: details of one event
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# unknown event id returns the generic error (pinned: no event ids are listed to look up here)  [pinned-bug]
GET {{base_url}}/rest/timeline/getEventInformation/nosuch/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: one argument only
GET {{base_url}}/rest/timeline/getEventInformation/E_JES14
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
