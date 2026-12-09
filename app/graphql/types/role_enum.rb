module Types
  class RoleEnum < Types::BaseEnum
    description 'User roles'

    value 'admin'
    value 'super_admin'
    value 'member'
  end
end
