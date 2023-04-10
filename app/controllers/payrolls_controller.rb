class PayrollsController < ApplicationController
    before_action :check_login
    
    def store_form
      render :store_form
    end

    def employee_form
      if current_user.manager_role?
        redirect_to home_path
      else
        render :employee_form
      end
    end

    def employee_payroll
      @employee = Employee.find(params[:employee_id])
      @calculator = PayrollCalculator.new(DateRange.new(params[:start_date].to_date, params[:end_date].to_date))
      @employee_payroll = @calculator.create_payroll_record_for(@employee)
      render :employee_payroll
    end

    def store_payroll
      @calculator = PayrollCalculator.new(DateRange.new(params[:start_date].to_date, params[:end_date].to_date))
      if params[:store_id].present?
        @store = Store.find(params[:store_id])
        @store_payroll = @calculator.create_payrolls_for(@store)
      else
        @store_payroll = @calculator.create_payrolls_for(current_user.current_assignment.store)
      end
      render :store_payroll
    end
end