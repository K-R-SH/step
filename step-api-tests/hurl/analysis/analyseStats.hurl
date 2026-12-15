# analysis/analyseStats: word statistics for a passage
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# contract and golden
GET {{base_url}}/rest/analysis/analyseStats/KJV/John.3/WORD/CHAPTER/false/en/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.passageStat" exists
jsonpath "$.passageStat" isCollection
jsonpath "$.lexiconWords" exists
jsonpath "$.lexiconWords" isCollection
jsonpath "$.passageStat.reference" isCollection
jsonpath "$.passageStat.stats" isCollection
jsonpath "$.passageStat.stats.G4100" count == 3
jsonpath "$.lexiconWords" isCollection

# error: unknown version
GET {{base_url}}/rest/analysis/analyseStats/NOSUCH/John.3/WORD/CHAPTER/false/en/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

# error: too few arguments
GET {{base_url}}/rest/analysis/analyseStats/KJV/John.3
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
