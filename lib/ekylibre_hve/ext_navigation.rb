module EkylibreHve
  class ExtNavigation
    NAVIGATION_FILE = 'navigation.xml'.freeze

    def self.add_navigation_xml_to_existing_tree
      new.merge_into_existing_tree
    end

    def initialize
      @plugin_tree = Ekylibre::Navigation::Tree
                       .load_file(navigation_file_path,
                                  :navigation,
                                  %i[part group item])
    end

    def merge_into_existing_tree
      @plugin_tree.children.each do |part|
        navigation_part = Ekylibre::Navigation.tree.get(part.name)
        next unless navigation_part
        part.children.each do |group|
          navigation_group = navigation_part.get(group.name) || begin
            navigation_part.add_child(group)
            navigation_part.children.last
          end
          group.children.each do |item|
            navigation_item = navigation_group.get(item.name)
            unless navigation_item
              navigation_group.add_child(item)
              navigation_item = navigation_group.children.last
            end
            item.pages.each { |page| navigation_item.add_page(page) }
          end
        end
      end
      Ekylibre::Navigation.tree.rebuild_index!
      Ekylibre::Navigation.tree
    end

    private

      def navigation_file_path
        EkylibreHve::Engine.root.join('config', NAVIGATION_FILE)
      end
  end
end
