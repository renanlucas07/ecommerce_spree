set :server_name, 'ip-172-31-33-131'

set :ssh_options, {
  forward_agent: true,
  auth_methods: ["publickey"],
  keys: ["#{Dir.home}/caju-store.pem"]
}

server 'test', port: 22, user: 'ubuntu', roles: %w{web app db}, primary: true
set :branch, "main"
set :rails_env, :production
set :env, "production"
set :application, 'caju_store'
