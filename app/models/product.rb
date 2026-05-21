class Product < ApplicationRecord
  has_neighbors :embedding
  after_create :set_embedding

  def prompt
     "PRODUCT id: #{id}, name: #{name}, description: #{description}, price: #{price} url: '/products/#{id}'\n"
  end


  private

  # instance method => trousers.set_embedding
  def set_embedding
    embedding = RubyLLM.embed("Product: #{name}. Description: #{description}")
    self.update(embedding: embedding.vectors)
  end
end
