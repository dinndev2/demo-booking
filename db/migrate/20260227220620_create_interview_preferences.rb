class CreateInterviewPreferences < ActiveRecord::Migration[8.0]
  def change
    create_table :interview_preferences do |t|
      t.references :interview_request, null: false, foreign_key: true
      t.references :interview_slot, null: false, foreign_key: true
      t.references :contractor, null: false, foreign_key: true
      
      t.timestamps
    end
    # Prevent duplicate selections
    add_index :interview_preferences, [:contractor_id, :interview_slot_id], unique: true

    # Handy query index
    add_index :interview_preferences, [:interview_request_id, :contractor_id]
  end
end
