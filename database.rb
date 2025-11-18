require 'pg'

class Database
  def self.connect
    PG.connect(
      dbname: 'library_mgmt_app',
      user: 'postgres',
      password: 'Anu123@postgres'
    )
  end
end