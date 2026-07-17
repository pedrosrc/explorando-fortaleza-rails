require "rails_helper"

RSpec.describe User, type: :model do
  it "is valid with an email and password" do
    user = User.new(email: "test@example.com", password: "password123")
    expect(user).to be_valid
  end

  it "is invalid without an email" do
    user = User.new(email: nil, password: "password123")
    expect(user).not_to be_valid
  end

  it "is invalid with a duplicate email" do
    User.create!(email: "duplicate@example.com", password: "password123")
    user = User.new(email: "duplicate@example.com", password: "password123")
    expect(user).not_to be_valid
  end
end
