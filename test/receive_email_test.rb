require_relative "test_helper"

class ReceiveEmailTest < DeployagramTest
  EMAIL_JSON = <<~JSON.freeze
    {
      "email": "eddie@eddie.com",
      "subject": "Test email subject in here",
      "body": "Simple text email body"
    }
  JSON

  def test_acceptsAnEmailRequest
    response = when_the_email_is_posted

    then_the_response_is_no_content(response)
    then_the_response_is_json(response)
  end

  private

  def when_the_email_is_posted
    send_through_proxy(:post, body: EMAIL_JSON)
  end

  def then_the_response_is_no_content(response)
    assert_equal "204", response.code
  end

  def then_the_response_is_json(response)
    assert_includes response["content-type"], "application/json"
  end
end
