module Api::V1
  class EmployeesController < ApiController
    # Controller Code

    before_action :set_employee, only: [:show]

    # GET /employees
    def index
        @employees = Employee.all.active.alphabetical
        render json: EmployeeSerializer.new(@employees)
        #render json: @employees
    end

    # GET /employees/1
    def show
        #render json: @employee
        render json: EmployeeSerializer.new(@employee)
    end

      # # POST /employees
      # def create
      #   @employee = Employee.new(employee_params)

      #   if @employee.save
      #     render json: EmployeeSerializer.new(@employee), status: :created, location: @employee
      #   else
      #     render json: EmployeeSerializer.new(@employee).errors, status: :unprocessable_entity
      #   end
      # end

      # # PATCH/PUT /employees/1
      # def update
      #   if @employee.update(employee_params)
      #     render json: EmployeeSerializer.new(@employee)
      #   else
      #     render json: EmployeeSerializer.new(@employee).errors, status: :unprocessable_entity
      #   end
      # end

      # # DELETE /employees/1
      # def destroy
      #   @employee.destroy
      # end

    private
        # Use callbacks to share common setup or constraints between actions.
        def set_employee
        @employee = Employee.find(params[:id])
        end

        # # Only allow a trusted parameter "white list" through.
        # def employee_params
        # params.permit(:first_name, :last_name, :ssn, :date_of_birth, :phone, :role, :username, :active)
        # end


  end
end