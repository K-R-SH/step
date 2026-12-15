# bible/getNextChapter: chapter after a reference
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# last chapter of the Bible
GET {{base_url}}/rest/bible/getNextChapter/Rev.22/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.osisKeyId" exists
jsonpath "$.osisKeyId" isString
jsonpath "$.name" exists
jsonpath "$.name" isString
jsonpath "$.lastChapter" exists
jsonpath "$.lastChapter" isBoolean
jsonpath "$.osisKeyId" == "Rev.22"
jsonpath "$.lastChapter" == true

# error: unknown book
GET {{base_url}}/rest/bible/getNextChapter/Nosuch.1/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible reference \"Nosuch.1\" is not a valid reference in the KJV Bible/commentary."

# error: one argument only
GET {{base_url}}/rest/bible/getNextChapter/John.3
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
