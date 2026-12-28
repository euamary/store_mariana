require "rails_helper"

RSpec.describe "Newsletter subscribers", type: :request do
  def subscribe(email)
    post newsletter_subscribers_path, params: { newsletter_subscriber: { email: email } }
  end

  it "saves a valid email only once" do
    expect {
      subscribe("ana@example.com")
      subscribe(" ANA@example.com ")
    }.to change(NewsletterSubscriber, :count).by(1)
  end

  it "does not save an invalid email" do
    expect { subscribe("ana") }.not_to change(NewsletterSubscriber, :count)
  end
end
