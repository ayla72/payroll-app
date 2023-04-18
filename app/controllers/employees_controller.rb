class EmployeesController < ApplicationController
    # Controller Code

    before_action :set_employee, only: [:show, :edit, :update, :destroy]
    before_action :check_login
    authorize_resource

    def index
        if @current_user.employee_role?
            redirect_to employee_info_path
        else
        @employees = Employee.all.paginate(page: params[:page]).per_page(15)
        if @current_user.manager_role?
            @active_employees = @current_user.current_assignment.store.employees.active
            @inactive_employees = @current_user.current_assignment.store.employees.inactive
        else
            @active_employees = Employee.active
            @inactive_employees = Employee.inactive
        end
    end
    end

    def new
        @employee = Employee.new
    end

    def edit
    end

    def show
        @current_assignment = @employee.current_assignment
        @other_assignments = @employee.assignments
    end


    def create
        @employee = Employee.new(employee_params)
        if @employee.save
          flash[:notice] = "Successfully added #{@employee.proper_name} as an employee."
          redirect_to @employee
        else
            flash[:notice] = "creation failed."
            render action: 'new'
        end
      end


    def update
    if @employee.update(employee_params)
        flash[:notice] = "Updated #{@employee.proper_name}'s information."
        redirect_to @employee
    else
        render :edit
    end
    end

    # DELETE /employees/1
    def destroy
        if @employee.destroy
          flash[:notice] = "Successfully deleted employee."
          redirect_to employees_path
        else
          flash[:alert] = "Cannot delete an employee with a past assignment record or an open shift."
          render :show
        end

    end

    private
        # Use callbacks to share common setup or constraints between actions.
        def set_employee
        @employee = Employee.find(params[:id])
        end

        # # Only allow a trusted parameter "white list" through.
        def employee_params
        params.require(:employee).permit(:first_name, :last_name, :ssn, :phone, :date_of_birth, :role, :username, :password, :password_confirmation, :active)
        end
end
