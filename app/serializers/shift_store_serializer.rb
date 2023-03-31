class ShiftStoreSerializer
    include FastJsonapi::ObjectSerializer
    set_type :store
    attribute :name
end
