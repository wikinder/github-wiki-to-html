##
# Gollum configuration to be imported into the main script.
#
# frozen_string_literal: true

# Options for the `Gollum::Wiki` constructor.
GOLLUM_OPTIONS = {
  # Base path for internal links.
  base_path: HOME_URL.to_s,

  # Replace spaces with hyphens in internal links.
  hyphened_tag_lookup: true,

  # Prevent adding `class="editable"` to section headings.
  allow_editing: false,

  # Override Gollum's filter chain to keep it minimal.
  # `:Tags` - Convert internal link syntax to standard Markdown links.
  # `:Render` - Render Markdown to HTML.
  filter_chain: [:Tags, :Render],
}

# Use Commonmarker as the Markdown renderer.
GitHub::Markup::Markdown::MARKDOWN_GEMS.clear
GitHub::Markup::Markdown::MARKDOWN_GEMS['commonmarker'] = proc do |markdown|
  ::Commonmarker.to_html(markdown, options: {
    render: {
      # Allow raw HTML tags to support `<details>` etc.
      unsafe: true,
    },
    extension: {
      # Enable GFM extensions.
      strikethrough: true,
      tagfilter: true,
      table: true,
      autolink: true,
      tasklist: true,
      footnotes: true,
    },
  })
end
