# bible/expandKeyToChapter: currently fails with a stack overflow (pinned)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# pinned bug: a valid call returns the generic error (StackOverflowError server-side, also on Java 8)  [pinned-bug]
GET {{base_url}}/rest/bible/expandKeyToChapter/KJV/KJV/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: too few arguments
GET {{base_url}}/rest/bible/expandKeyToChapter/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
