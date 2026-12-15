# Non-REST route: /sitemap_version* (XML site map)
# Layers: contract (status, XML), golden values (one URL per installed module), error cases.

GET {{base_url}}/sitemap_version_1.xml
HTTP 200
[Asserts]
xpath "boolean(//*[local-name()='loc'][text()='https://www.stepbible.org/version.jsp?version=KJV'])" == true

# The upper-case route behaves the same
GET {{base_url}}/SITEMAP_version_1.xml
HTTP 200

# Error case: other sitemap names are not routed (container 404)
GET {{base_url}}/sitemap.xml
HTTP 404
