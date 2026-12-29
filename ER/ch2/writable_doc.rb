# Class that models a plain text document, complete with title and
# author.
#
# @example
#    doc = Document.new(
#      title: "Hamlet",
#      author: "Shakespeare",
#      content: "To be or ..."
#    )
#
#    puts doc.title
#    puts doc.author
#    puts doc.content
#
# @author Russ Olsen & Brandon Weaver
#
class Document
  attr_accessor :writable
  attr_reader :title, :author, :content

  # The same applies to individual methods:
  # Creates a new instance of a Document
  #
  # @param title [String]
  #   Title of the Document
  # @param author [String]
  #   Author of the Document
  # @param content [String]
  #   The content of the Document
  #
  # @return [Document]

  def initialize(title:, author:, content:)
    @title = title
    @author = author
    @content = content
  end

  def title=(new_title)
    raise "Can't modify a readonly document!" if @read_only

    @title = new_title
  end

  def words
    @content.split
  end

  def word_count
    words.size
  end
end
