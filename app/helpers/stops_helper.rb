module StopsHelper
  def output_current_time
    current_time = DateTime.now
  # Return current time in a human-readable format: DDst, Dec, 2025 HH:MM:SS
  DateTime.now.strftime("%d %b, %Y %H:%M:%S")
  end
end
