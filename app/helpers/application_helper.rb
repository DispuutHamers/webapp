module ApplicationHelper

  def current_user?(user)
    current_user.id == user.id
  end

  def lid?
    return unless logged_in?

    redirect_to root_path, notice: "Je account mag niet bij deze resource." unless current_user&.lid? || current_user&.olid?
  end

  def ilid?
    logged_in?
  end

  # Page numbers to show around the current page, e.g. [1, :gap, 7, 8, "9", 10, 11, :gap, 36].
  # The current page is a String; links are Integers.
  def pagination_series(pagy, window: 2)
    pages = ([1, pagy.last] + ((pagy.page - window)..(pagy.page + window)).to_a).select { |p| p.between?(1, pagy.last) }.uniq.sort
    pages.each_with_object([]) do |page, series|
      series << :gap if series.any? && page - series.last.to_i > 1
      series << (page == pagy.page ? page.to_s : page)
    end
  end
end
