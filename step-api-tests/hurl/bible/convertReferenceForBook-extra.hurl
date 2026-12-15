# requires-modules: ESV_th
# convertReferenceForBook (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in convertReferenceForBook.hurl

# contract and golden
GET {{base_url}}/rest/bible/convertReferenceForBook/John.3.16/KJV/ESV_th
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
jsonpath "$.osisKeyId" == "John.3.16"
jsonpath "$.name" == "Joh 3:16"
