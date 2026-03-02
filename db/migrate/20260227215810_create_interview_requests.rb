class CreateInterviewRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :interview_requests do |t|
      t.references :client, null: false, foreign_key: true
      t.references :contractor, null: false, foreign_key: true
      t.integer :status, default: 0
      t.string :timezone, default: 'UTC'
      t.string :title
      t.string :notes

      t.timestamps
    end
    add_index :interview_requests, :status
    add_index :interview_requests, [:client_id, :contractor_id]
  end
end
