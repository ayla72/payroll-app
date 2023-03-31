class ShiftUpcomingSerializer
    include FastJsonapi::ObjectSerializer
    attribute :store do |object|
        object.store.name
    end

    attribute :shifts do |object|
        ShiftUShiftSerializer.new(object)
    end
end