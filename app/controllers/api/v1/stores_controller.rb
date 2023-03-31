module Api::V1
  class StoresController < ApiController
    # Controller Code

    before_action :set_store, only: [:show, :upcoming]

    # GET /stores
    def index
      @stores = Store.all.alphabetical
      render json: StoreSerializer.new(@stores)
    end

    # GET /stores/1
    def show
      render json: StoreSerializer.new(@store)
    end

    def upcoming
      @upcoming_shifts=@store.shifts.upcoming.by_employee
      render json: ShiftUpcomingSerializer.new(@upcoming_shifts)
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_store
        @store = Store.find(params[:id])
      end
  end
end