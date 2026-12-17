#entry point for meetings controller
class MeetingsController < ApplicationController
  before_action :lid?
  before_action :set_meeting, only: [:show, :notuleer, :edit, :update, :destroy]
  before_action :admin_user?, only: [:notuleer, :destroy, :create, :new]
  breadcrumb 'Vergaderingen', :meetings_path

  def index
    @pagy, @meetings = pagy(Meeting.all.order(date: :desc))
  end

  def show
    breadcrumb @meeting.onderwerp, meeting_path(@meeting)
  end

  def new
    @meeting = Meeting.new
    breadcrumb 'Nieuwe vergadering', new_meeting_path
  end

  def edit
    breadcrumb @meeting.onderwerp, meeting_path(@meeting)
    breadcrumb 'Wijzig vergadering', edit_meeting_path(@meeting)
  end

  def notuleer
    if (draft = @meeting.drafts.where(user: current_user).take)
      @meeting.notes = draft.rich_data
    end

    breadcrumb @meeting.onderwerp, meeting_path(@meeting)
    breadcrumb 'Notuleren', "/notuleer/#{@meeting.id}"
  end

  def create
    meeting = Meeting.new(meeting_params)
    save_object(meeting)
  end

  def update
    respond_to do |format|
      if params[:commit] == "Opslaan"
        @meeting.notes = meeting_params[:notes]
        if @meeting.save
          format.html { redirect_to @meeting, notice: 'Vergadering is geüpdate.' }
        else
          render :edit, status: :unprocessable_entity
        end
      elsif params[:commit] == "Annuleren"
        @meeting.drafts.where(user: current_user).take&.destroy
        format.html { redirect_to @meeting, notice: "Concept is verwijderd." }
      elsif params[:commit] == "Verstuur"
        format.html do
          @meeting.attributes = meeting_params.except(:notes)
          if @meeting.save
            redirect_to(@meeting, notice: 'Vergadering is geüpdate.')
          else
            render :edit, status: :unprocessable_entity
          end
        end
      elsif @meeting.save_draft(current_user)
        format.js { head :no_content }
      else
        format.html { render :notuleer, status: :unprocessable_entity }
        format.js { head :unprocessable_entity }
      end
    end
  end

  def destroy
    delete_object(@meeting)
  end

  private

  def set_meeting
    @meeting = Meeting.includes(:chairman, :secretary).find(params[:id])
  end
end
