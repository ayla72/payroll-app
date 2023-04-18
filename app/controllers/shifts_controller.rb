class ShiftsController < ApplicationController
    before_action :set_shift, only: [:show, :edit, :update, :destroy]
    before_action :check_login
    authorize_resource

    def index
        @shifts=Shift.all.paginate(page: params[:page]).per_page(15)
    end


    def show
    end

    def new
      @shift = Shift.new
    end

    def create
      @shift = Shift.new(shift_params)
      if @shift.save
        flash[:notice] = "Successfully added the shift."
        redirect_to @shift
      else
        render :new
      end
    end

    def edit
    end

    def update
      if @shift.update(shift_params)
        flash[:notice] = "Updated shift information."
        redirect_to @shift
      else
        render :edit
      end
    end

    def destroy
      if @shift.destroy
        flash[:notice] = "Removed shift from the system."
        redirect_to shifts_path
      else
        render :show
      end
    end

    def time_clock
      @shift_today = current_user.shifts.for_dates(DateRange.new(Date.current, Date.current)).first
      if @shift_today.nil?
        flash[:notice] = "You do not have any shifts today"
        redirect_to home_path
      end
    end


    def time_in
      @shift_today = current_user.shifts.for_dates(DateRange.new(Date.current, Date.current)).pending.first
      if @shift_today.nil?
        flash[:notice] = "You do not have any shifts today"
        redirect_to home_path
      else
        @shift_today.update(start_time: Time.current)
        @shift_today.update(end_time: Time.current+3.hours)
        @shift_today.update(status: "started")
        flash[:notice] = "Your shift has started."
        redirect_to home_path
      end
    end

    def time_out
      @shift_today = current_user.shifts.for_dates(DateRange.new(Date.current, Date.current)).first
      if @shift_today.nil?
        flash[:notice] = "You do not have any shifts today"
        redirect_to home_path
      else
        @shift_today.update(end_time: Time.current)
        @shift_today.update(status: "finished")
        flash[:notice] = "Your shift has ended."
        redirect_to home_path
      end
    end

    private

    # Use callbacks to share common setup or constraints between actions.
    def set_shift
      @shift = Shift.find(params[:id])
    end

    # Only allow a trusted parameter "white list" through.
    def shift_params
      params.require(:shift).permit(:assignment_id, :date, :start_time, :end_time, :notes, :status)
    end
  end

