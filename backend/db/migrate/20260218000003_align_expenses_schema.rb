class AlignExpensesSchema < ActiveRecord::Migration[7.2]
  def up
    return if column_exists?(:expenses, :date)

    add_column :expenses, :date, :date

    execute <<-SQL.squish
      UPDATE expenses SET date = DATE(created_at) WHERE date IS NULL
    SQL

    change_column_null :expenses, :date, false
    remove_column :expenses, :payer_name if column_exists?(:expenses, :payer_name)
  end

  def down
    return unless column_exists?(:expenses, :date)

    add_column :expenses, :payer_name, :string, limit: 100, null: false, default: "Unknown"
    change_column_default :expenses, :payer_name, from: "Unknown", to: nil
    remove_column :expenses, :date
  end
end
