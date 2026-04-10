Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post 'merge', to: 'pdf#merge'
    end
  end
end
