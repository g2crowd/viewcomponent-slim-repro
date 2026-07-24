# Replicates view_component_slim_compatibility (internal G2 gem):
#   Temple::Templates::Rails factory with generator: RailsOutputBuffer + streaming: true
#   This is what triggers the output-buffer ordering bug in ViewComponent 4.x.
ActiveSupport.on_load(:view_component) do
  require 'slim'
  require 'temple'

  slim_handler_factory = Temple::Templates::Rails(
    Slim::Engine,
    register_as: :slim,
    generator: Temple::Generators::RailsOutputBuffer,
    disable_capture: true,
    streaming: true
  )
  ActionView::Template.register_template_handler(:slim, slim_handler_factory.new)
end
