# bible/getFeatures: option codes available for a version
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# error: too few arguments
GET {{base_url}}/rest/bible/getFeatures/KJV
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."
