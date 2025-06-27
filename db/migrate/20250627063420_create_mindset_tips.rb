class CreateMindsetTips < ActiveRecord::Migration[7.2]
  def change
    create_table :mindset_tips do |t|
      t.string :topic
      t.string :industry
      t.text :strategy
      t.text :case_study
      t.string :sentiment
      t.string :source_url

      t.timestamps
    end
    add_index :mindset_tips, :topic
  end
end
