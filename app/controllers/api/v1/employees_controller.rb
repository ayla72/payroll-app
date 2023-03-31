module Api::V1
  class EmployeesController < ApplicationController
      # Controller Code
      before_action :set_employee, only: [:show]

      # GET /employees
      def index
          @employees = Employee.all.active.alphabetical

          render json: EmployeeSerializer.new(@employees)
      end

      # GET /employees/1
      def show
          render json: EmployeeSerializer.new(@employee)
      end

      private
      # Use callbacks to share common setup or constraints between actions.
      def set_employee
          @employee = Employee.find(params[:id])
      end

      # Only allow a trusted parameter "white list" through.
      def employee_params
          params.permit(:first_name, :last_name, :ssn, :username, :role, :active)
      end
  end
end