class ShiftUShiftSerializer
    include FastJsonapi::ObjectSerializer
    set_type :shift
    attribute :employee do |object|
        ShiftEmployeeSerializer.new(obejct.employee)
    end
    attribute :date
    attribute :start_time do |object|
        object.star_time.strftime("%H:%H")
    end

    attribute :end_time do |object|
        object.end_time.strftime("%H:%H")
    end
end