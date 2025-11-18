module FormHelper
  def form_errors_for(record)
    return if record.errors.empty?

    content_tag :div, style: "color: red" do
      safe_join([
        content_tag(:h2, "#{pluralize(record.errors.count, 'error')} prohibited this #{record.model_name.human.downcase} from being saved:"),
        content_tag(:ul) do
          safe_join(record.errors.map { |error| content_tag(:li, error.full_message) })
        end
      ])
    end
  end

  def form_input(form, field, type: :text_field, label: nil, subtitle: nil, **opts)
    content_tag :div do
      elements = [form.label(field, label || field.to_s.humanize)]

      if subtitle.present?
        elements << content_tag(:div, subtitle, class: "form-input-subtitle")
      end

      elements << form.public_send(type, field, opts)

      safe_join(elements, "\n".html_safe)
    end
  end

  def enum_options_for(klass, enum_name)
    klass.public_send(enum_name.to_s.pluralize).keys.map { |k| [k.humanize, k] }
  end

  def enum_select(form, klass, enum_name, label = nil)
    content_tag :div do
      safe_join([
        form.label(enum_name, label || enum_name.to_s.humanize),
        form.select(enum_name, enum_options_for(klass, enum_name), {}, {})
      ], "\n".html_safe)
    end
  end

  def form_actions(form, cancel_path, submit_text: "Save")
    content_tag :div do
      safe_join([
        form.submit(submit_text),
        " ".html_safe,
        link_to("Cancel", cancel_path)
      ])
    end
  end
end
