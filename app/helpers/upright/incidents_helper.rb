module Upright::IncidentsHelper
  # Wraps a text field or text area in a picker that offers past entries from
  # `url`. The named form fields are sent along so the server can rank for the
  # services and status being written about. With `autofill`, a change to those
  # fields replaces the text with the top suggestion unless someone has typed
  # their own, or the form has an element matching the `autofill_unless`
  # selector.
  def suggestion_picker(url:, fields: [], autofill: false, autofill_unless: nil, &block)
    tag.div class: "picker", data: { controller: "suggestions", suggestions_url_value: url, suggestions_fields_value: fields,
      suggestions_autofill_value: autofill, suggestions_autofill_unless_value: autofill_unless } do
      safe_join [
        capture(&block),
        tag.div(class: "picker__completion", aria: { hidden: true }, data: { suggestions_target: "completion" }),
        tag.ul(class: "picker__list", role: "listbox", hidden: true, data: { suggestions_target: "list" })
      ]
    end
  end

  def suggestion_input_data
    { suggestions_target: "input", action: "input->suggestions#input focus->suggestions#show blur->suggestions#hide keydown->suggestions#navigate scroll->suggestions#sync" }
  end

  # Form times are entered in the app's zone, so their labels name it.
  def time_zone_name
    Time.zone.name
  end

  # The time now in the app's zone. The clock controller rewrites the clock 12- or
  # 24-hour to match the browser's datetime inputs; the zone stays as the server names it.
  def clock_now
    now = Time.current
    clock = tag.time now.strftime("%H:%M"), datetime: now.iso8601, data: { controller: "clock", clock_time_zone_value: Time.zone.tzinfo.name }

    safe_join [ clock, now.strftime("%Z") ], " "
  end

  def history_when_label(incident)
    if incident.maintenance?
      maintenance_window_description(incident)
    elsif incident.resolved_at
      "#{incident.starts_at.to_fs(:month_day_at_zone)}, resolved after #{distance_of_time_in_words(incident.starts_at, incident.resolved_at)}"
    else
      "Started #{incident.starts_at.to_fs(:month_day_at_zone)}"
    end
  end
end
