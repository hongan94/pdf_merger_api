# app/controllers/api/v1/pdf_controller.rb
require 'combine_pdf'

class Api::V1::PdfController < ApplicationController
  def merge
    return render json: { error: 'No files' }, status: 400 if params[:files].blank?

    pdf = CombinePDF.new

    params[:files].each do |file|
      pdf << CombinePDF.load(file.tempfile.path) # ✅ FIX Ở ĐÂY
    end

    output_path = Rails.root.join("tmp", "merged_#{Time.now.to_i}.pdf")
    pdf.save output_path

    send_file output_path, type: 'application/pdf', disposition: 'attachment'
  end
end
