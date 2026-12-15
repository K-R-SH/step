# requires-modules: ESV_th
# getBibleText (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in getBibleText.hurl

# pinned: /external/v1/getBibleText 5 args  [pinned-bug]
GET {{base_url}}/external/v1/getBibleText/KJV/John.3.16/HVN/ESV_th/INTERLEAVED
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
