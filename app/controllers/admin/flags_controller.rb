module Admin
  class FlagsController < Admin::BaseController
    before_action :authorize_for_flags
    def index
      @pagy, @flags = pagy(Flag.by_status(params.fetch(:status, 'active')).ordered_by_most_recent, items: 20)
    end

    def show
      @flag = Flag.find(params[:id])
    end

    def update
      @flag = Flag.find(params[:id])
      action = Flags::ActionFactory.for(params[:action_taken])
      result = action.perform(flag: @flag, admin_user: current_admin_user)

      if result.success?
        redirect_to admin_flag_path(@flag), notice: result.message
      else
        redirect_to admin_flag_path(@flag), alert: result.message
      end
    end

    private
    def authorize_for_flags

      return if AdminUserPolicy.new(current_admin_user).view_flags?

        redirect_to admin_root_path, alert: 'You are not authorized'
    end
  end
end
