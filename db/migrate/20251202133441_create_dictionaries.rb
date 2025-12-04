class CreateDictionaries < ActiveRecord::Migration[8.0]
  def change
    create_table :dictionaries do |t|
      t.string :english
      t.string :polish

      t.timestamps
    end
  end
end
