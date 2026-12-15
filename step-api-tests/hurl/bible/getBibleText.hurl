# bible/getBibleText: passage text, overloads with 2 to 5 arguments
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 2 args: passage, default options
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16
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
jsonpath "$.previousChapter" exists
jsonpath "$.previousChapter" isCollection
jsonpath "$.nextChapter" exists
jsonpath "$.nextChapter" isCollection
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
jsonpath "$.options" exists
jsonpath "$.options" isString
jsonpath "$.selectedOptions" exists
jsonpath "$.selectedOptions" isString
jsonpath "$.removedOptions" exists
jsonpath "$.removedOptions" isCollection
jsonpath "$.searchType" == "PASSAGE"
jsonpath "$.masterVersion" == "KJV"
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.reference" == "Joh 3:16"
jsonpath "$.longName" == "John 3:16"
jsonpath "$.previousChapter.osisKeyId" == "John.2"
jsonpath "$.nextChapter.osisKeyId" == "John.4"
jsonpath "$.startRange" == 27182
jsonpath "$.endRange" == 27182
jsonpath "$.value" contains "everlasting"
jsonpath "$.value" contains "class='passageContentHolder'"

# 3 args: single-letter options HVN (headings, verse numbers, notes)
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN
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
jsonpath "$.previousChapter" exists
jsonpath "$.previousChapter" isCollection
jsonpath "$.nextChapter" exists
jsonpath "$.nextChapter" isCollection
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
jsonpath "$.options" exists
jsonpath "$.options" isString
jsonpath "$.selectedOptions" exists
jsonpath "$.selectedOptions" isString
jsonpath "$.removedOptions" exists
jsonpath "$.removedOptions" isCollection
jsonpath "$.selectedOptions" matches "^[HVN]{3}$"
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.value" contains "class='verseNumber'"

# 5 args: interlinear mode with the same version
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN/KJV/INTERLINEAR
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
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.previousChapter" exists
jsonpath "$.previousChapter" isCollection
jsonpath "$.nextChapter" exists
jsonpath "$.nextChapter" isCollection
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
jsonpath "$.options" exists
jsonpath "$.options" isString
jsonpath "$.selectedOptions" exists
jsonpath "$.selectedOptions" isString
jsonpath "$.removedOptions" exists
jsonpath "$.removedOptions" isCollection
jsonpath "$.interlinearMode" == "INTERLINEAR"
jsonpath "$.osisId" == "John.3.16"

# error: only one argument
GET {{base_url}}/rest/bible/getBibleText/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: unknown version
GET {{base_url}}/rest/bible/getBibleText/NOSUCH/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: unknown book in reference
GET {{base_url}}/rest/bible/getBibleText/KJV/Nosuch.99
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible reference \"Nosuch.99\" is not a valid reference in the KJV Bible/commentary."

# error: option words are not option codes (HEADINGS)
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HEADINGS
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# POST gives the same shape as GET
POST {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN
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
jsonpath "$.previousChapter" exists
jsonpath "$.previousChapter" isCollection
jsonpath "$.nextChapter" exists
jsonpath "$.nextChapter" isCollection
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
jsonpath "$.options" exists
jsonpath "$.options" isString
jsonpath "$.selectedOptions" exists
jsonpath "$.selectedOptions" isString
jsonpath "$.removedOptions" exists
jsonpath "$.removedOptions" isCollection
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.selectedOptions" matches "^[HVN]{3}$"
