class PolishController < ApplicationController
  def index
      @dictionary_words = Dictionary.all
      @dictionary_word = Dictionary.find(1)
  end
end
