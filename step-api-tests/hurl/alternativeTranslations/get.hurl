# alternativeTranslations/get: other translations of a passage
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden (no alternatives are indexed in the bundle, pinned)  [pinned-bug]
GET {{base_url}}/rest/alternativeTranslations/get/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.versionVerses" exists
jsonpath "$.versionVerses" isCollection
jsonpath "$.versionVerses" count == 0

# error: no argument
GET {{base_url}}/rest/alternativeTranslations/get
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
