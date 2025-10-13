# frozen_string_literal: true

module ApplicationHelper
  def flash_css_class(type)
    case type
    when "notice", "info", "success"
       "bg-green-50 border border-green-200 text-green-800"
    when "error", "danger", "alert"
      "bg-red-50 border border-red-200 text-red-800"
    else
      "bg-gray-50 border border-gray-200 text-gray-800"
    end
  end
end
