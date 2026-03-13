class MessagesController < ApplicationController
  before_action :set_room

  def create
    @message = @room.messages.build(body: params.dig(:message, :body), user: Current.user)
    unless @room.members.include?(Current.user)
      head :forbidden
      return
    end
    if @message.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @room }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("new_message", partial: "messages/form", locals: { room: @room, message: @message }) }
        format.html { redirect_to @room }
      end
    end
  end

  private

  def set_room
    @room = Room.find(params[:room_id])
  end
end
