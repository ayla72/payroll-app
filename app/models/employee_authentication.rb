module EmployeeAuthentication


  # login by username
  def Employee.authenticate(username, password)
    find_by_username(username).try(:authenticate, password)
  end

end