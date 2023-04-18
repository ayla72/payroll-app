class HomeController < ApplicationController
    def index
      if current_user && current_user.employee_role?
        redirect_to time_clock_path
      else
        render :index
      end
    end

    def about
    end

    def contact
    end

    def privacy
    end

  end