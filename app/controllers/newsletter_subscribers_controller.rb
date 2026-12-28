class NewsletterSubscribersController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 10, within: 3.minutes, only: :create

  def create
    subscriber = NewsletterSubscriber.new(params.expect(newsletter_subscriber: [ :email ]))

    # An address that is already on the list gets the same answer as a new one
    if subscriber.valid?
      NewsletterSubscriber.create_or_find_by!(email: subscriber.email)
      redirect_to root_path, notice: t(".success")
    else
      redirect_to root_path, alert: t(".invalid")
    end
  end
end
