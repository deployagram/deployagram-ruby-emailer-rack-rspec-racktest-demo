RSpec.describe "RejectInvalidEmailRequestTest" do
  it "rejectsAnEmailThatIsNotValidJson" do
    response = when_a_body_that_is_not_json_is_posted

    then_the_response_is(400, response)
  end

  it "rejectsAnEmailRequestThatIsNotAPost" do
    response = when_a_get_request_is_sent

    then_the_response_is(405, response)
  end

  def when_a_body_that_is_not_json_is_posted
    send_from_dont_forget(:post, body: "this is not json")
  end

  def when_a_get_request_is_sent
    send_from_dont_forget(:get)
  end

  def then_the_response_is(status, response)
    expect(response.status).to eq(status)
  end
end
