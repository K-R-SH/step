# requires-modules: ESV_th
# masterSearch (default version is the ESV): the rest of this file is in masterSearch.hurl

# pinned: blank items fall back to the default passage view (signature is just the mode)  [pinned-bug]
GET {{base_url}}/rest/search/masterSearch/%20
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
jsonpath "$.signature" == "-NONE-"
jsonpath "$.searchType" == "PASSAGE"
jsonpath "$.masterVersion" == "ESV"
