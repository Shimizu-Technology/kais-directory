Rails.application.routes.draw do
  post '/twiml/incoming', to: 'twiml#incoming'
  post '/twiml/route',    to: 'twiml#route'

  resources :directory_entries
  resources :site_settings, only: [:index, :update]

  get '/health', to: proc { [200, { 'Content-Type' => 'application/json' }, ['{"status":"ok"}']] }
end
