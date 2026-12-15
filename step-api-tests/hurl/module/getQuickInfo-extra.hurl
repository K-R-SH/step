# requires-modules: ESV_th
# getQuickInfo (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in getQuickInfo.hurl

# 3 args: Strong's number
GET {{base_url}}/rest/module/getQuickInfo/ESV_th/John.3.16/G0025
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.morphInfos" exists
jsonpath "$.morphInfos" isCollection
jsonpath "$.vocabInfos" exists
jsonpath "$.vocabInfos" isCollection
jsonpath "$.vocabInfos[0].strongNumber" == "G0025"
jsonpath "$.morphInfos" count == 0

# 4 args: with a blank morphology argument
GET {{base_url}}/rest/module/getQuickInfo/ESV_th/John.3.16/G0025/%20
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.morphInfos" exists
jsonpath "$.morphInfos" isCollection
jsonpath "$.vocabInfos" exists
jsonpath "$.vocabInfos" isCollection
jsonpath "$.vocabInfos[0].strongNumber" == "G0025"

# 5 args: with a user language
GET {{base_url}}/rest/module/getQuickInfo/ESV_th/John.3.16/G0025/%20/en
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.morphInfos" exists
jsonpath "$.morphInfos" isCollection
jsonpath "$.vocabInfos" exists
jsonpath "$.vocabInfos" isCollection
jsonpath "$.vocabInfos[0].strongNumber" == "G0025"

# error: two arguments only
GET {{base_url}}/rest/module/getQuickInfo/ESV_th/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
