defmodule WorkOS.Focus.Interruption do
  use Ecto.Schema
  import Ecto.Changeset

  schema "interruptions" do
    field :occurred_at, :utc_datetime
    field :note, :string
    field :category, :string
    belongs_to :focus_block, WorkOS.Focus.FocusBlock
    timestamps(updated_at: false)
  end

  def changeset(i, attrs) do
    i
    |> cast(attrs, [:occurred_at, :note, :category, :focus_block_id])
    |> validate_required([:occurred_at, :focus_block_id])
  end
end

