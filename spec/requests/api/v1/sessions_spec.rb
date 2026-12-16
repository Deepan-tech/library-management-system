require "rails_helper"

RSpec.describe "Web Session Authentication", type: :request do
  let!(:student) { create(:student) }
  let!(:admin) { create(:admin) }

  describe "POST /login" do
    context "when a Student provides valid credentials" do
      it "logs in the Student and redirects to the Student dashboard" do
        post login_path, params: {
          email: student.email,
          password: "Password123!"
        }

        expect(response).to redirect_to(student_dashboard_path)
        get student_dashboard_path
        expect(response).to have_http_status(:ok)
      end
    end

    context "when an Admin provides valid credentials" do
      it "logs in the Admin and redirects to the Admin dashboard" do
        # puts "Admin email: #{admin.email}"
        # puts "Password authentication: #{admin.authenticate('Password123!').present?}"
        post login_path, params: {
          email: admin.email,
          password: "Password123!"
        }

        expect(response).to redirect_to(admin_dashboard_path)

        get admin_dashboard_path

        expect(response).to have_http_status(:ok)
      end
    end

    context "when credentials are invalid" do
      it "does not log in and renders the login page" do
        post login_path, params: {
          email: student.email,
          password: "WrongPassword"
        }

        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "rejects an unknown email" do
        post login_path, params: {
          email: "unknown@example.com",
          password: "Password123!"
        }

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE /logout" do
    it "logs out the user and redirects to login" do
      post login_path, params: {
        email: student.email,
        password: "Password123!"
      }

      delete logout_path

      expect(response).to redirect_to(login_path)

      get student_dashboard_path

      expect(response).to redirect_to(login_path)
    end
  end

  describe "dashboard access restrictions" do
    context "when nobody is logged in" do
      it "redirects from the Student dashboard to login" do
        get student_dashboard_path

        expect(response).to redirect_to(login_path)
      end

      it "redirects from the Admin dashboard to login" do
        get admin_dashboard_path

        expect(response).to redirect_to(login_path)
      end
    end

    context "when a Student is logged in" do
      before do
        post login_path, params: {
          email: student.email,
          password: "Password123!"
        }
      end

      it "allows access to the Student dashboard" do
        get student_dashboard_path

        expect(response).to have_http_status(:ok)
      end

      it "denies access to the Admin dashboard" do
        get admin_dashboard_path

        expect(response).to redirect_to(login_path)
      end
    end

    context "when an Admin is logged in" do
      before do
        post login_path, params: {
          email: admin.email,
          password: "Password123!"
        }
      end
    
      it "allows access to the Admin dashboard" do
        get admin_dashboard_path

        expect(response).to have_http_status(:ok)
      end


      it "denies access to the Student dashboard" do
        get student_dashboard_path

        expect(response).to redirect_to(login_path)
      end
    end
  end
end
