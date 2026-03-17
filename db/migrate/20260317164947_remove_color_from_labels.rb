class RemoveColorFromLabels < ActiveRecord::Migration[8.1]
  def change
    remove_column :labels, :color, :string
  end
end
