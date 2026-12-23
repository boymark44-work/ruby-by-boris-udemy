# Define a Project class below.
# The instantiation should define 3 instance variables:
#  - @name set to "Q4 Tech updates"
#  - @budget set to 100000
#  - @team_members set to ["Piers", "Rob", "Jon"]
#
# Define 3 getter methods (name, budget, team_members) to return
# the value of the respective instance variables
#
# Define 1 setter method (budget=) to update the value 
# of the @budget instance variable


class Project
  def initialize
    @name = "Q4 Tech Updates"
    @budget = 100_000
    @team_members = ["Piers", "Rob", "John"]
  end

  def name
    @name
  end

  def budget
    @budget
  end

  def team_members
    @team_members
  end

  # The setter method demo:
  def budget=(new_budget)
    @budget = new_budget
  end
end

# Define an instance object first:
project = Project.new
puts "New object = #{project}"
puts "Their initialized values = #{project.inspect}"

# The setter method implementation:
puts "\n"
puts "Original initialized value = #{project.budget}"
project.budget = 500_000
puts "Updated budget via setter = #{project.budget}"