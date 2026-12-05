require 'ekylibre_hve/version'
require 'ekylibre_hve/engine'
require 'ekylibre_hve/ext_navigation'

module EkylibreHve
  REFERENTIEL_VERSION = 'V4.4'.freeze

  def self.root
    Pathname.new(File.expand_path('..', __dir__))
  end

  # Maximum theoretical points per indicator (from grille V4.4).
  MAX_POINTS = {
    biodiversity:  36,
    phytosanitary: 63,
    fertilisation: 53,
    irrigation:    34
  }.freeze
end
