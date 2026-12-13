require "i18n"

I18n.available_locales = [:en, :zh_CN]
%w[i18n concurrent-ruby].each do |name|
  gem = Gem.loaded_specs.fetch(name)
  puts "#{gem.full_name} from #{gem.full_gem_path}"
end
puts RUBY_DESCRIPTION
