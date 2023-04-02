class HomeController < ApplicationController
    def index
    end

    def about
    end

    def contact
    end

    def privacy
    end

    def search
      redirect_back(fallback_location: home_path) if params[:query].blank?
      @query = params[:query]
    #   @employees = Employee.search(@query)
    #   @stores = Store.search(@query)
    #   @total_hits = @employee.size + @store.size
    end
  end