class CreateStops < ActiveRecord::Migration[8.0]
  def change
    create_table :stops do |t|
      t.string :id_parada
      t.integer :id_nucleo
      t.string :id_zona
      t.string :nombre
      t.float :latitud
      t.float :longitud
      t.integer :id_municipio
      t.string :municipio
      t.string :nucleo

      t.timestamps
    end
  end
end
