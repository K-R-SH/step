# search/masterSearch: the main search (1 to 9 arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 1 arg: text search
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Ctext=love
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "TEXT"
jsonpath "$.signature" startsWith "version=KJV|text=love"
jsonpath "$.query" == "love"
jsonpath "$.total" == 281
jsonpath "$.pageSize" == 60
jsonpath "$.pageNumber" == 1

# 1 arg: reference search
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Creference=John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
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
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.longName" == "John 3:16"
jsonpath "$.value" contains "everlasting"

# 1 arg: Strong's search
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.strongHighlights" exists
jsonpath "$.strongHighlights" isCollection
jsonpath "$.definitions" exists
jsonpath "$.definitions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "ORIGINAL_GREEK_RELATED"
jsonpath "$.signature" startsWith "version=KJV|strong=G0025"

# 1 arg: subject search
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Csubject=love
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "SUBJECT_SIMPLE"
jsonpath "$.signature" startsWith "version=KJV|subject=love"

# 2 args: options
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Ctext=love/HVN
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "TEXT"
jsonpath "$.total" == 281

# 3 args: display mode INTERLINEAR
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Creference=John.3.16/HVN/INTERLINEAR
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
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
jsonpath "$.interlinearMode" == "NONE"
jsonpath "$.signature" == "version=KJV|reference=John.3.16-INTERLINEAR-"

# 4 args: page number 2
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Ctext=love/HVN/NONE/2
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.interlinearMode" exists
jsonpath "$.interlinearMode" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "TEXT"
jsonpath "$.pageNumber" == 2

# 5 args: filter
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025/HVN/NONE/1/ALL
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.strongHighlights" exists
jsonpath "$.strongHighlights" isCollection
jsonpath "$.definitions" exists
jsonpath "$.definitions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.signature" == "version=KJV|strong=G0025-NONE-ALL--0"

# 6 args: sort
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025/HVN/NONE/1/ALL/RELEVANCE
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.strongHighlights" exists
jsonpath "$.strongHighlights" isCollection
jsonpath "$.definitions" exists
jsonpath "$.definitions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.signature" == "version=KJV|strong=G0025-NONE-ALL-RELEVANCE-0"

# 7 args: context
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025/HVN/NONE/1/ALL/RELEVANCE/0
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.strongHighlights" exists
jsonpath "$.strongHighlights" isCollection
jsonpath "$.definitions" exists
jsonpath "$.definitions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.signature" == "version=KJV|strong=G0025-NONE-ALL-RELEVANCE-0"

# 8 args: user language
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025/HVN/NONE/1/ALL/RELEVANCE/0/en
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.time" exists
jsonpath "$.time" isInteger
jsonpath "$.signature" exists
jsonpath "$.signature" isString
jsonpath "$.searchType" exists
jsonpath "$.searchType" isString
jsonpath "$.masterVersion" exists
jsonpath "$.masterVersion" isString
jsonpath "$.extraVersions" exists
jsonpath "$.extraVersions" isString
jsonpath "$.searchTokens" exists
jsonpath "$.searchTokens" isCollection
jsonpath "$.timeTookTotal" exists
jsonpath "$.timeTookTotal" isInteger
jsonpath "$.query" exists
jsonpath "$.query" isString
jsonpath "$.total" exists
jsonpath "$.total" isInteger
jsonpath "$.timeTookToRetrieveScripture" exists
jsonpath "$.timeTookToRetrieveScripture" isInteger
jsonpath "$.results" exists
jsonpath "$.results" isCollection
jsonpath "$.strongHighlights" exists
jsonpath "$.strongHighlights" isCollection
jsonpath "$.definitions" exists
jsonpath "$.definitions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isCollection
jsonpath "$.pageSize" exists
jsonpath "$.pageSize" isInteger
jsonpath "$.pageNumber" exists
jsonpath "$.pageNumber" isInteger
jsonpath "$.searchRestriction" exists
jsonpath "$.searchRestriction" isString
jsonpath "$.searchType" == "ORIGINAL_GREEK_RELATED"

# 9 args: countOnly=true returns the generic error (pinned)  [pinned-bug]
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cstrong=G0025/HVN/NONE/1/ALL/RELEVANCE/0/en/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: unknown search type token
GET {{base_url}}/rest/search/masterSearch/version=KJV%7Cnosuch=x
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
