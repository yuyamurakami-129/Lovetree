class ErrorsController < ApplicationController
  def not_found
    render(file: Rails.root.join("public/404.html"), status: 404, layout: false)
  end

  def internal_error
    render(file: Rails.root.join("public/500.html"), status: 500, layout: false)
  end
end
