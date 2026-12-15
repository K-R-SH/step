# bible/getBibleByVerseNumber: passage by internal verse numbers (5 or 6 arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 5 args: verse numbers 27182 to 27183 (John 3:16-17 in the KJV versification)
GET {{base_url}}/rest/bible/getBibleByVerseNumber/KJV/27182/27183/true/HVN
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.value" exists
jsonpath "$.value" isString
jsonpath "$.reference" exists
jsonpath "$.reference" isString
jsonpath "$.osisId" exists
jsonpath "$.osisId" isString
jsonpath "$.fragment" exists
jsonpath "$.fragment" isBoolean
jsonpath "$.multipleRanges" exists
jsonpath "$.multipleRanges" isBoolean
jsonpath "$.startRange" exists
jsonpath "$.startRange" isInteger
jsonpath "$.endRange" exists
jsonpath "$.endRange" isInteger
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.longName" exists
jsonpath "$.longName" isString
jsonpath "$.masterVersion" == "KJV"
jsonpath "$.searchType" == "PASSAGE"
jsonpath "$.value" contains "class='passageContentHolder'"

# error: unknown version
GET {{base_url}}/rest/bible/getBibleByVerseNumber/NOSUCH/27182/27183/true/HVN
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: non-numeric verse id
GET {{base_url}}/rest/bible/getBibleByVerseNumber/KJV/abc/27183/true/HVN
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: too few arguments
GET {{base_url}}/rest/bible/getBibleByVerseNumber/KJV/27182
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
