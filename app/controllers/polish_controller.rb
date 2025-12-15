require 'debug'
class PolishController < ApplicationController
  
$ans_global="an asnswer"

  def index
      @dictionary_words = Dictionary.all
      $dictionary_word = Dictionary.find(1)
      $ans_global = params[:answer2]
      #debugger

  end

  def create
    #render :show
          #params.expect(:answer2)

          $ans_global=params.require(:answer2)
#debugger
      if $ans_global != $dictionary_word.polish
        render plain: "NOK: #{$ans_global}, #{$dictionary_word.polish}"
        #polish_path
      else
         render plain: "OK: #{$ans}"
      end
    #render plain: "OK: #{$ans}"
    #render html: helpers.tag.strong("Not Found")


  end

  def show
    @ans
  end


end
