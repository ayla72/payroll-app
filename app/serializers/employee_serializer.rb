class EmployeeSerializer
    include FastJsonapi::ObjectSerializer
    attribute :name do |object|
        object.name
    end

    attribute :phone do |object|
        object.phone.insert(3,"-").insert(7,"-")
    end

    attribute :age

    attribute :role do |object|
        object.role.capitalize
    end

    attribute :current_assignment do |object|
        EmployeeAssignmentSerializer.new(object.current_assignment)
    end

    attribute :recent_shifts do |object|
        object.shifts.finished.for_past_days(7).map do |shift|
            EmployeeShiftSerializer.new(shift)
        end
    end
end