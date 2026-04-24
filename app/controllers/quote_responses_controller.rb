class QuoteResponsesController < ApplicationController
  before_action :set_quote
  before_action :set_sort_by

  def create
    @quote_response = @quote.quote_responses.build(quote_response_params)
    @saved = @quote_response.save

    if @saved
      flash.now[:notice] = "Quote response submitted successfully!"
      @quote_response = @quote.quote_responses.build
    else
      flash.now[:alert] = "Please correct the errors below."
    end

    load_quote_state

    respond_to do |format|
      format.turbo_stream { render status: @saved ? :ok : :unprocessable_entity }
      format.html do
        if @saved
          redirect_to quote_path(@quote, sort_by: @sort_by), notice: "Quote response submitted successfully!"
        else
          render "quotes/show", status: :unprocessable_entity
        end
      end
    end
  end

  private

  def quote_response_params
    params.require(:quote_response).permit(
      :supplier_name, :supplier_email, :price, :contact_info, :notes, :delivery_days
    )
  end

  def set_quote
    @quote = Quote.find(params[:quote_id])
  end

  def set_sort_by
    @sort_by = params[:sort_by].presence_in(%w[price delivery_time]) || "price"
  end

  def load_quote_state
    @quote_responses = @quote.quote_responses.sorted(@sort_by).load
    @best_quote = @quote.quote_responses.by_price.first
  end
end
