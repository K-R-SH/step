# bible/getBibleBookNames: book names starting with a prefix
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden
GET {{base_url}}/rest/bible/getBibleBookNames/Jo/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isCollection
jsonpath "$" count == 5
jsonpath "$[0].sectionType" exists
jsonpath "$[0].shortName" exists
jsonpath "$[0].fullName" exists
jsonpath "$[0].wholeBook" exists
jsonpath "$[0].osisID" exists
jsonpath "$[0].passage" exists
jsonpath "$[?(@.osisID=='John')].fullName" == "John"
jsonpath "$[0].sectionType" == "BIBLE_BOOK"

# error: unknown version
GET {{base_url}}/rest/bible/getBibleBookNames/Jo/NOSUCH
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: one argument only
GET {{base_url}}/rest/bible/getBibleBookNames/Jo
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
