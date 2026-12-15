# search/getSubjectVerses: verses for a subject heading (3 to 5 arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 3 args: no entries for an unindexed heading (pinned)  [pinned-bug]
GET {{base_url}}/rest/search/getSubjectVerses/love/love/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.subjectEntries" exists
jsonpath "$.subjectEntries" isCollection
jsonpath "$.masterVersionSwapped" exists
jsonpath "$.masterVersionSwapped" isBoolean
jsonpath "$.subjectEntries" count == 0
jsonpath "$.masterVersionSwapped" == false

# 4 args: with a limiting reference
GET {{base_url}}/rest/search/getSubjectVerses/love/love/KJV/John
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.subjectEntries" exists
jsonpath "$.subjectEntries" isCollection
jsonpath "$.masterVersionSwapped" exists
jsonpath "$.masterVersionSwapped" isBoolean
jsonpath "$.subjectEntries" isCollection

# 5 args: with a context
GET {{base_url}}/rest/search/getSubjectVerses/love/love/KJV/John/1
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.subjectEntries" exists
jsonpath "$.subjectEntries" isCollection
jsonpath "$.masterVersionSwapped" exists
jsonpath "$.masterVersionSwapped" isBoolean
jsonpath "$.subjectEntries" isCollection

# error: two arguments only
GET {{base_url}}/rest/search/getSubjectVerses/love/love
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
