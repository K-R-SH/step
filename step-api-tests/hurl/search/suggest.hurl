# search/suggest: auto-complete suggestions (1 to 4 arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# 2 args: Strong's number suggestion
GET {{base_url}}/rest/search/suggest/G0025/version%3DKJV%7C
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 2
jsonpath "$[0].itemType" exists
jsonpath "$[0].suggestion" exists
jsonpath "$[0].grouped" exists
jsonpath "$[0].maxReached" exists
jsonpath "$[0].count" exists
jsonpath "$[0].itemType" == "greek"
jsonpath "$[0].suggestion.strongNumber" == "G0025"
jsonpath "$[0].suggestion.gloss" == "to love"
jsonpath "$[1].itemType" == "text"

# 2 args: word suggestions
GET {{base_url}}/rest/search/suggest/love/version%3DKJV%7C
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 14
jsonpath "$[0].itemType" exists
jsonpath "$[0].suggestion" exists
jsonpath "$[0].grouped" exists
jsonpath "$[0].maxReached" exists
jsonpath "$[0].count" exists
jsonpath "$[0].itemType" == "greekMeanings"
jsonpath "$[0].suggestion.strongNumber" isString

# 3 args: references only
GET {{base_url}}/rest/search/suggest/John/version%3DKJV%7C/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 1
jsonpath "$[0].itemType" exists
jsonpath "$[0].suggestion" exists
jsonpath "$[0].grouped" exists
jsonpath "$[0].maxReached" exists
jsonpath "$[0].count" exists
jsonpath "$[0].itemType" == "reference"
jsonpath "$[0].suggestion.osisID" == "John"
jsonpath "$[0].suggestion.fullName" == "John"

# 4 args: with a search language
GET {{base_url}}/rest/search/suggest/love/version%3DKJV%7C/false/10
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 14
jsonpath "$[0].itemType" exists
jsonpath "$[0].suggestion" exists
jsonpath "$[0].grouped" exists
jsonpath "$[0].maxReached" exists
jsonpath "$[0].count" exists
jsonpath "$[0].itemType" isString

# error: input only (1 argument)
GET {{base_url}}/rest/search/suggest/love
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

# error: blank input
GET {{base_url}}/rest/search/suggest/%20/version%3DKJV%7C
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
