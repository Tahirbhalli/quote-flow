module ApplicationHelper
  def flash_classes(type)
    {
      notice: "bg-green-100 border-green-400 text-green-700",
      alert: "bg-red-100 border-red-400 text-red-700"
    }.fetch(type.to_sym, "bg-blue-100 border-blue-400 text-blue-700")
  end
end
