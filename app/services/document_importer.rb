class DocumentImporter
  class Error < StandardError; end

  ALLOWED_EXTENSIONS = %w[.txt .md].freeze
  MAX_BYTES = 1.megabyte

  def self.call(file, user)
    ext = File.extname(file.original_filename).downcase
    raise Error, "Unsupported file type. Upload a .txt or .md file." unless ALLOWED_EXTENSIONS.include?(ext)
    raise Error, "File is too large (max 1 MB)." if file.size > MAX_BYTES

    text = file.read.to_s.dup.force_encoding("UTF-8")
    raise Error, "File is not valid UTF-8 text." unless text.valid_encoding?
    raise Error, "File is empty." if text.strip.empty?

    title = File.basename(file.original_filename, ext).strip.presence || "Imported document"
    html = ext == ".md" ? markdown_to_html(text) : text_to_html(text)

    user.documents.create!(title: title.truncate(200), content: html)
  end

  def self.markdown_to_html(text)
    renderer = Redcarpet::Render::HTML.new(escape_html: true)
    Redcarpet::Markdown.new(renderer).render(text)
  end

  def self.text_to_html(text)
    text.split(/\n{2,}/).map do |paragraph|
      "<p>#{ERB::Util.html_escape(paragraph.strip).gsub("\n", "<br>")}</p>"
    end.join
  end
end
