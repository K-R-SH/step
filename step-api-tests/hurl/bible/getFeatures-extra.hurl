# requires-modules: ESV_th
# getFeatures (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in getFeatures.hurl

# contract and golden
GET {{base_url}}/rest/bible/getFeatures/KJV/ESV_th/INTERLEAVED
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.options" exists
jsonpath "$.options" isCollection
jsonpath "$.options" isCollection

# error: unknown version
GET {{base_url}}/rest/bible/getFeatures/NOSUCH/ESV_th/INTERLEAVED
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."
