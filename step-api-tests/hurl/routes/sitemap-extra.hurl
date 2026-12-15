# requires-modules: ESV_th,abpen_sb,abpgk_sb,SBLG_th,CPDV,SpaRV1909,ChiUn,ChiUns,FreSeg21,NIV,NIVUK,Abbott,TSK
# sitemap (module count 15): the rest of this file is in sitemap.hurl

GET {{base_url}}/sitemap_version_1.xml
HTTP 200
[Asserts]
xpath "string(//*[local-name()='url'][1]/*[local-name()='loc'])" == "https://www.stepbible.org/version.jsp?version=abpen_sb"
xpath "string(count(//*[local-name()='url']))" == "15"

# The upper-case route behaves the same
GET {{base_url}}/SITEMAP_version_1.xml
HTTP 200
[Asserts]
xpath "string(count(//*[local-name()='url']))" == "15"
