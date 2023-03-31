class StoreSerializer
    include FastJsonapi::ObjectSerializer
    attribute :name

    attribute :address do |object|
        "%s %s, %s %s" % [object.street, object.city, object.state, object.zip]
    end

    attribute :num_current_employees do |object|
        i=0
        object.assignments.current.uniq.each do |employee|
            i=i+1
        end
        i
    end

    attribute :list_current_employees do |object|
        elist=[]
        object.assignments.current.uniq.each do |assignment|
            elist<<assignment.employee.name
        end
        elist
    end
end