class RoomsController < ApplicationController
  before_action :set_room, only: %i[ show invite ]

  def index
    @rooms = Current.user.rooms.order(updated_at: :desc)
  end

  def new
    @room = Room.new
  end

  def create
    @room = Room.new(room_params.merge(owner: Current.user))
    if @room.save
      redirect_to @room, notice: "Room was created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    unless @room.members.include?(Current.user)
      redirect_to rooms_path, alert: "You are not a member of this room."
    end
    @messages = @room.messages.includes(:user).order(:created_at)
    @message = Message.new
  end

  def invite
    unless @room.owner == Current.user
      redirect_to @room, alert: "Only the owner can invite members."
      return
    end
    user = User.find_by(email_address: User.normalize_value_for(:email_address, params[:email_address]))
    if user.nil?
      redirect_to @room, alert: "User not found."
    elsif @room.members.include?(user)
      redirect_to @room, alert: "#{user.name} is already a member."
    else
      @room.memberships.create!(user: user)
      redirect_to @room, notice: "#{user.name} has been invited."
    end
  end

  private

  def set_room
    @room = Room.find(params[:id])
  end

  def room_params
    params.expect(room: [ :name ])
  end
end
