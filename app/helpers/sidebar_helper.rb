module SidebarHelper
  # Configuration for sidebar items
  SIDEBAR_ITEMS = [
    {
      section: 'Section 1',
      items: [
        { label: 'Model 1' }, # add "step" attributes to these items which link to models
        { label: 'Model 2' }
      ]
    },
    {
      section: 'Section 2',
      items: [
        { label: 'Model 3' }
      ]
    }
  ].freeze

  # Configuration for settings sidebar items
  SETTINGS_ITEMS = [
    {
      section: 'Account Settings',
      items: [
        { label: 'Profile', path: :settings_profile_path },
        { label: 'Email', path: :settings_email_path },
        { label: 'Password', path: :settings_password_path },
        { label: 'Account', path: :settings_user_path }
      ]
    },
    {
      section: 'Store Settings',
      items: [
        { label: 'Users', path: :store_users_path }
      ],
      admin_only: true
    }
  ].freeze

  def sidebar_item_link(item, resource)
    path = resource ? polymorphic_path([:edit, resource]) : '#'
    link_to path do
      concat(content_tag(:span, item[:label], class: 'step-item-label'))
    end
  end

  def settings_item_link(item)
    link_to item[:label], send(item[:path])
  end

  
end
