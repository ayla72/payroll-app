class EmployeeShiftSerializer
    include FastJsonapi::ObjectSerializer
    set_type :shift

    attributes :date, :status
    attributes :start_time do |object|
        object.start_time.strftime("%H:%M")
    end

    attributes :end_time do |object|
        object.end_time.strftime("%H:%M")
    end

end
