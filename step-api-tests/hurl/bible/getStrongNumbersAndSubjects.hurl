# bible/getStrongNumbersAndSubjects: Strong's numbers and subjects in a passage
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 2 args
GET {{base_url}}/rest/bible/getStrongNumbersAndSubjects/KJV/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.strongData" exists
jsonpath "$.strongData" isCollection
jsonpath "$.counts" exists
jsonpath "$.counts" isCollection
jsonpath "$.ot" exists
jsonpath "$.ot" isBoolean
jsonpath "$.verse" exists
jsonpath "$.verse" isString
jsonpath "$.multipleVerses" exists
jsonpath "$.multipleVerses" isBoolean
jsonpath "$.allMorphsInVerse" exists
jsonpath "$.allMorphsInVerse" isString
jsonpath "$.translationTipsFN" exists
jsonpath "$.translationTipsFN" isString
jsonpath "$.strongData['John.3.16']" isCollection
jsonpath "$.strongData['John.3.16'][?(@.strongNumber=='G0025')].gloss" == "to love"

# 3 args: with a language
GET {{base_url}}/rest/bible/getStrongNumbersAndSubjects/KJV/John.3.16/en
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.strongData" exists
jsonpath "$.strongData" isCollection
jsonpath "$.counts" exists
jsonpath "$.counts" isCollection
jsonpath "$.ot" exists
jsonpath "$.ot" isBoolean
jsonpath "$.verse" exists
jsonpath "$.verse" isString
jsonpath "$.multipleVerses" exists
jsonpath "$.multipleVerses" isBoolean
jsonpath "$.allMorphsInVerse" exists
jsonpath "$.allMorphsInVerse" isString
jsonpath "$.translationTipsFN" exists
jsonpath "$.translationTipsFN" isString
jsonpath "$.strongData['John.3.16'][?(@.strongNumber=='G0025')].gloss" == "to love"

# error: unknown version
GET {{base_url}}/rest/bible/getStrongNumbersAndSubjects/NOSUCH/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: one argument only
GET {{base_url}}/rest/bible/getStrongNumbersAndSubjects/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
