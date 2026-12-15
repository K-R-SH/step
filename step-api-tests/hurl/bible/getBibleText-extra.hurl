# requires-modules: ESV_th,NIV
# getBibleText (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in getBibleText.hurl

# 4 args: a second version (extra version)
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN/ESV_th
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
jsonpath "$.extraVersions" == "ESV_th"
jsonpath "$.interlinearMode" == "INTERLEAVED"
jsonpath "$.masterVersion" == "KJV"

# 5 args: explicit interleaved mode
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN/ESV_th/INTERLEAVED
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
jsonpath "$.extraVersions" == "ESV_th"
jsonpath "$.interlinearMode" == "INTERLEAVED"

# licensed text (ESV_th): structure only, body checked by hash
GET {{base_url}}/rest/bible/getBibleText/ESV_th/John.3.16/HVN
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
jsonpath "$.masterVersion" == "ESV"
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.value" matches "^<div tabindex"

# error: unknown interlinear mode
GET {{base_url}}/rest/bible/getBibleText/KJV/John.3.16/HVN/ESV_th/BADMODE
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# licensed text (NIV): the module in the bundle is locked, so no verse text comes back (pinned)
GET {{base_url}}/rest/bible/getBibleText/NIV/John.3.16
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
jsonpath "$.masterVersion" == "NIV"
jsonpath "$.osisId" == "John.3.16"
jsonpath "$.value" not contains "verseLink"
