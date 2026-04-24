class QuotesController < ApplicationController
  def index
    @quotes = Quote.includes(:quote_responses).order(created_at: :desc)
  end

  def new
    @quote = Quote.new
  end

  def create
    @quote = Quote.new(quote_params)
    if @quote.save
      redirect_to @quote, notice: "Quote request created successfully. Share the quote ID with suppliers."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @quote = Quote.find(params[:id])
    @sort_by = params[:sort_by].presence_in(%w[price delivery_time]) || "price"
    @quote_responses = @quote.quote_responses.sorted(@sort_by).load
    @best_quote = @quote.quote_responses.by_price.first
    @quote_response = @quote.quote_responses.build
  end

  private

  def quote_params
    params.require(:quote).permit(
      :customer_name, :customer_email, :customer_phone,
      :material_description, :quantity, :unit, :delivery_location, :share_contact_info
    )
  end
end
