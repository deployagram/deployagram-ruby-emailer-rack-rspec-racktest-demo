RSpec.describe "ReceiveEmailTest" do
  let(:email_json) do
    <<~JSON
      {
        "email": "eddie@eddie.com",
        "subject": "Test email subject in here",
        "body": "Simple text email body"
      }
    JSON
  end

  # The Emailer's contract also sends Content-Type: application/json with the 204. Rack 3 does not allow that header on a
  # 204, and rack-test's response drops it, so this test cannot see it. The HTTP-based Emailer demos check it.
  it "acceptsAnEmailRequest" do
    response = when_the_email_is_posted

    then_the_response_is_no_content(response)
  end

  def when_the_email_is_posted
    send_from_dont_forget(:post, body: email_json)
  end

  def then_the_response_is_no_content(response)
    expect(response.status).to eq(204)
  end

end
