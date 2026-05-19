class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.integer :product_id
      t.integer :rating
      t.text :comment
      t.string :reviewer_name
      t.string :reviewer_email

      t.timestamps
    end
  end
end
