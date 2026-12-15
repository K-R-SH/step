# bible/getPlainTextPreview: plain text of a passage
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden (public domain text)
GET {{base_url}}/rest/bible/getPlainTextPreview/KJV/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isString
jsonpath "$" == "For God so loved the world , that he gave his only begotten Son , that whosoever believeth in him should not perish , but have everlasting life ."

# error: unknown version
GET {{base_url}}/rest/bible/getPlainTextPreview/NOSUCH/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: one argument only
GET {{base_url}}/rest/bible/getPlainTextPreview/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
