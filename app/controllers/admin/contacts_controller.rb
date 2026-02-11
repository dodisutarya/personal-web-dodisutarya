class Admin::ContactsController < Admin::BaseController
  before_action :set_contact, only: [ :show, :destroy ]

  def index
    @contacts = Contact.newest_first
  end

  def show
    @contact.mark_as_read!
  end

  def destroy
    @contact.destroy
    redirect_to admin_contacts_path, notice: "Message deleted."
  end

  private

  def set_contact
    @contact = Contact.find(params[:id])
  end
end
