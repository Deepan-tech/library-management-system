require "rails_helper"

RSpec.describe "API V1 Profiles", type: :request do
  describe "GET /api/v1/me" do
    let!(:student) { create(:student) }
    let!(:admin) { create(:admin) }

    context "when the token is missing" do
      it "returns unauthorized" do
        get api_v1_me_path

        expect(response).to have_http_status(:unauthorized)

        body = JSON.parse(response.body)
        expect(body["message"]).to eq("Missing token")
      end
    end

    context "when the token is invalid" do
      it "returns unauthorized" do
        get api_v1_me_path, headers: {
          "Authorization" => "Bearer invalid.token.value"
        }

        expect(response).to have_http_status(:unauthorized)

        body = JSON.parse(response.body)
        expect(body["message"]).to eq("Invalid or expired token")
      end
    end

    context "when a Student token is valid" do
      it "returns Student details" do
        token = JwtService.encode(
          sub: student.id,
          role: "student"
        )

        get api_v1_me_path, headers: {
          "Authorization" => "Bearer #{token}"
        }

        body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(body["message"]).to eq("Authenticated successfully")
        expect(body["user"]["id"]).to eq(student.id)
        expect(body["user"]["email"]).to eq(student.email)
        expect(body["user"]["role"]).to eq("student")
      end
    end

    context "when an Admin token is valid" do
      it "returns Admin details" do
        token = JwtService.encode(
          sub: admin.id,
          role: "admin"
        )

        get api_v1_me_path, headers: {
          "Authorization" => "Bearer #{token}"
        }

        body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(body["message"]).to eq("Authenticated successfully")
        expect(body["user"]["id"]).to eq(admin.id)
        expect(body["user"]["email"]).to eq(admin.email)
        expect(body["user"]["role"]).to eq("admin")
      end
    end
  end
end