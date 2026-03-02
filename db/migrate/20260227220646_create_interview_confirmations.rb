class CreateInterviewConfirmations < ActiveRecord::Migration[8.0]
  def change
    create_table :interview_confirmations do |t|
      t.references :interview_request, null: false, foreign_key: true
      t.references :interview_slot, null: false, foreign_key: true
      t.references :confirmed_by, null: false, foreign_key: { to_table: :clients } # client user
      t.timestamps
    end
  end
end
