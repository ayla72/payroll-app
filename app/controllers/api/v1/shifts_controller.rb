module Api::V1
  class ShiftsController < ApiController
    # Controller Code

    before_action :set_shift, only: [:show]

    # GET /shifts
    def index
      @shifts = Shift.all

      render json: @shifts
          #render json: ShiftSerializer.new(@shifts)
    end

    # GET /shifts/1
    def show
      render json: @shift
          #render json: ShiftSerializer.new(@shift)
    end

    private
        # Use callbacks to share common setup or constraints between actions.
    def set_shift
      @shift = Shift.find(params[:id])
    end

        # Only allow a trusted parameter "white list" through.
    def shift_params
    params.permit(:assignment_id, :date, :start_time, :end_time, :notes, :status)
    end
  end
end