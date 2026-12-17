# Be sure to restart your server when you modify this file.

# Define an application-wide content security policy.
# See the Securing Rails Applications Guide for more information:
# https://guides.rubyonrails.org/security.html#content-security-policy-header

Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src :self, "www.google.com", "maps.googleapis.com"
    policy.base_uri    :self
    policy.font_src    :self, :data, "fonts.gstatic.com"
    policy.img_src     "*", :data, :blob
    policy.object_src  :none
    policy.script_src  :self, :unsafe_inline, "www.google.com", "www.gstatic.com", "maps.googleapis.com"
    policy.style_src   :self, :unsafe_inline, "www.gstatic.com", "fonts.googleapis.com"
    policy.frame_ancestors :self
  end
end
