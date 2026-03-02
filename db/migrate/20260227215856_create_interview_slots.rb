class CreateInterviewSlots < ActiveRecord::Migration[8.0]
  def change
    create_table :interview_slots do |t|
      t.references :interview_request, null: false
      t.datetime :start_at
      t.datetime :end_at

      t.timestamps
    end
    add_index :interview_slots, [:interview_request_id, :start_at]
  end
end
