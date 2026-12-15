# module/getAllModules: installed modules (no arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden: the 15 modules of the standalone package, in this order
GET {{base_url}}/rest/module/getAllModules
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$[0].initials" exists
jsonpath "$[0].name" exists
jsonpath "$[0].hasStrongs" exists
jsonpath "$[0].hasMorphology" exists
jsonpath "$[0].hasRedLetter" exists
jsonpath "$[0].hasAllNTOTorBoth" exists
jsonpath "$[0].hasNotes" exists
jsonpath "$[0].hasHeadings" exists
jsonpath "$[0].questionable" exists
jsonpath "$[0].originalLanguage" exists
jsonpath "$[0].languageCode" exists
jsonpath "$[0].category" exists
jsonpath "$[0].languageName" exists
jsonpath "$[0].shortInitials" exists
jsonpath "$[0].hasSeptuagintTagging" exists
jsonpath "$[0].versification" exists
jsonpath "$[?(@.initials=='KJV')].name" == "King James Version (\"Authorised\") 1769 "
jsonpath "$[?(@.initials=='KJV')].hasStrongs" == true
jsonpath "$[?(@.initials=='KJV')].languageCode" == "en"

# error: extra argument selects no method
GET {{base_url}}/rest/module/getAllModules/extra
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
