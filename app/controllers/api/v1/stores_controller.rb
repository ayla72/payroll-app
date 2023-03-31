module Api::V1
  class StoresController < ApiController
    # Controller Code

    before_action :set_store, only: [:show, :upcoming]

    # GET /stores
    def index
      @stores = Store.all.alphabeticall

      #render json: @stores
      render json: StoreSerializer.new(@stores)
    end

    # GET /stores/1
    def show
      #render json: @store
      render json: StoreSerializer.new(@store)
    end

    def upcoming
      @upcoming_shifts=@store.shifts.upcoming.by_employee
      render json: ShiftUpcomingSerializer.new(@upcoming_shifts)
    end


  #   # POST /stores
  #   def create
  #     @store = Store.new(store_params)

  #     if @store.save
  #       render json: StoreSerializer.new(@store), status: :created, location: @store
  #     else
  #       render json: StoreSerializer.new(@store).errors, status: :unprocessable_entity
  #     end
  #   end

  #   # PATCH/PUT /stores/1
  #   def update
  #     if @store.update(store_params)
  #       render json: StoreSerializer.new(@store)
  #     else
  #       render json: StoreSerializer.new(@store).errors, status: :unprocessable_entity
  #     end
  #   end

  #   # DELETE /stores/1
  #   def destroy
  #     @store.destroy
  #   end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_store
        @store = Store.find(params[:id])
      end

      # # Only allow a trusted parameter "white list" through.
      # def store_params
      #   params.permit(:name, :street, :city, :state, :zip, :phone, :active)
      # end
  end
end