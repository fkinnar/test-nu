# USAGE : 
#
# Depuis le schell, taper :
#    (source rest.nu).name
# ou
#    (source rest.nu) | select name
# ou
#    do {source rest.nu} | select name

# Credentials - Supposés être dans les variables d'environnement
#
let client_id = $env.N2F_CLIENT_ID 
let client_secret = $env.N2F_CLIENT_SECRET 

# Requête d'autorisation 
#
let token_url = "https://www.n2f.com/services/api/v2/auth"
let response = (
    http post $token_url
    --content-type "application/json" {
      "client_id": $client_id,
      "client_secret": $client_secret
    }
)
let token = $response.response.token

# Requête API
#
let api_url = "https://www.n2f.com/services/api/v2/companies"
let companies = (
  http get $api_url --headers {
    "Authorization": ("Bearer " + $token)
  }
)

# Retourne la donnée
$companies.response.data
