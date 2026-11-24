require_relative "test_helper"

class RejectInvalidEmailRequestTest < EmailerTest
  def test_rejectsAnEmailThatIsNotValidJson
    response = when_a_body_that_is_not_json_is_posted

    then_the_response_is(400, response)
  end

  def test_rejectsAnEmailRequestThatIsNotAPost
    response = when_a_get_request_is_sent

    then_the_response_is(405, response)
  end

  private

  def when_a_body_that_is_not_json_is_posted
    send_request(:post, body: "this is not json")
  end

  def when_a_get_request_is_sent
    send_request(:get)
  end

  def then_the_response_is(status, response)
    assert_equal status.to_s, response.code
  end
end
