resource "authentik_provider_proxy" "homepage" {
  name               = "Provider for Homepage"
  internal_host      = ""
  external_host      = "https://homepage.mistyfumes.dev"
  authorization_flow = data.authentik_flow.default-authorization-flow.id
  invalidation_flow  = data.authentik_flow.default-invalidation-flow.id
  mode               = "forward_single"
}

resource "authentik_application" "homepage" {
  name              = "Homepage"
  slug              = "homepage"
  protocol_provider = authentik_provider_proxy.homepage.id
}