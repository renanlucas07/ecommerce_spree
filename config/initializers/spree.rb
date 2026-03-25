# Configure Spree Preferences
#
# Note: Initializing preferences available within the Admin will overwrite any changes that were made through the user interface when you restart.
#       If you would like users to be able to update a setting with the Admin it should NOT be set here.
#
# Note: If a preference is set here it will be stored within the cache & database upon initialization.
#       Just removing an entry from this initializer will not make the preference value go away.
#       Instead you must either set a new value or remove entry, clear cache, and remove database entry.
#
# In order to initialize a setting do:
# config.setting_name = 'new value'
Spree.config do |config|
  # Example:
  # Uncomment to stop tracking inventory levels in the application
  # config.track_inventory_levels = false
  Spree::Frontend::Config[:locale] = 'pt-BR'
  Spree::Backend::Config[:locale] = 'pt-BR'

  # Custom
  config.logo = 'logo-site.png'
end

# Configure Spree Dependencies
#
# Note: If a dependency is set here it will NOT be stored within the cache & database upon initialization.
#       Just removing an entry from this initializer will make the dependency value go away.
#
Spree.dependencies do |dependencies|
  # Example:
  # Uncomment to change the default Service handling adding Items to Cart
  # dependencies.cart_add_item_service = 'MyNewAwesomeService'
end

# Spree::Api::Dependencies.storefront_cart_serializer = 'MyRailsApp::CartSerializer'

Spree.user_class = "Spree::LegacyUser"

# if Rails.env == 'production'
#   bucket_name = 'caju-store-production'
# else
#   bucket_name = 'caju-store-dev'
# end
#
# attachment_config = {
#   s3_credentials: {
#     access_key_id:     '',
#     secret_access_key: '',
#     bucket:            bucket_name
#   },
#
#   storage:        :s3,
#   s3_region:      'sa-east-1',
#   s3_headers:     { "Cache-Control" => "max-age=31557600" },
#   s3_protocol:    "https",
#   bucket:         bucket_name,
#   url:            ":s3_domain_url",
#
#   path:           "/:class/:id/:style/:basename.:extension",
#   default_url:    "/:class/:id/:style/:basename.:extension",
# }
#
# attachment_config.each do |key, value|
#   Spree::Image.attachment_definitions[:attachment][key.to_sym] = value
# end
