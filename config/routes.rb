# frozen_string_literal: true

# HVE3 audits (the models are in the core)
Rails.application.routes.draw do
  concern :list do
    get :list, on: :collection
  end

  namespace :backend do
    resources :hve_audits, concerns: [:list] do
      member do
        get  :biodiversity
        post :recompute_biodiversity
        post :clone_from_previous
      end
      resources :biodiversity_items, controller: 'hve_biodiversity_items',
                                     except: %i[show index]
    end
  end
end
