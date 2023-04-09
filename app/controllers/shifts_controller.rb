class ShiftsController < ApplicationController
    before_action :set_shift, only: [:show, :edit, :update, :destroy]
    before_action :set_assignments, only: [:new, :edit]

    def index
      @shifts = Shift.all
    end

    def show
    end

    def new
      @shift = Shift.new
    end

    def edit
    end

    def create
      @shift = Shift.new(shift_params)
      if @shift.save
        redirect_to @shift, notice: 'Shift was successfully created.'
      else
        set_assignments
        render :new
      end
    end

    def update
      if @shift.update(shift_params)
        redirect_to @shift, notice: 'Shift was successfully updated.'
      else
        set_assignments
        render :edit
      end
    end

    def destroy
      if @shift.destroy
        redirect_to shifts_url, notice: 'Shift was successfully destroyed.'
      else
        redirect_to @shift, alert: 'Cannot destroy a finished shift.'
      end
    end

    private

    def set_shift
      @shift = Shift.find(params[:id])
    end

    def set_assignments
      @assignments = Assignment.all
    end

    def shift_params
      params.require(:shift).permit(:date, :start_time, :end_time, :notes, :status, :assignment_id)
    end
end
