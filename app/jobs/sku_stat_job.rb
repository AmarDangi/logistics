class SkuStatJob < ApplicationJob
  queue_as :default

  def perform(sku_stat)

     sku_stat.
  end


  private

  def calculate(sku)
    week = four_weeks
    
    week.each do |week_s|
      week_end = week_s.end_week
      
      total  = LineIteam.join(:order).where(original: true).sum(:quantity)
    end
  end


  def four_weeks
    # Find last 4 week
   today = Date.today
   last_week = today.begining_of_week - 4.week

  end
end
