class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name
      t.string :established_year
      t.references :user, null: false, foreign_key: true   //user_id blank company not saved successfully

      t.timestamps
    end
  end
end
