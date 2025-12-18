#include "..\AreaWave.mqh"


class CAquaBull: public CAreaWave
{
   public: CAquaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: CAquaBull(){};
   public: ~CAquaBull();

   protected: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsTouch(int shift = 0) = 0;
};


CAquaBull::CAquaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CAquaBull::~CAquaBull()
{
}


bool CAquaBull::IsConditionStart(int shift = 0)
{
   if(_timeFrame == PERIOD_M5)
   {
      if(_headArray.Total() > 0)
      {
         CRedBull* headRedWave = (CRedBull*)(_headArray._headRedWave);

         if(headRedWave.CountStopedGreenDay(iBarShift(Symbol(),_timeFrame, headRedWave.Start())) < 1)
            return false;

         CGreenDayBullAdvanced *lastGreenDay = headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 1);
         CGreenDayBullAdvanced *lastStopedGreenDay = lastGreenDay.GetIsFinish() ? lastGreenDay : headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 2);

         if(_headArray.Total() > 0)
            if(_headArray.At(_headArray.Total() - 1).Finish() > lastStopedGreenDay.GetDtFinish())
               return false;
      }
   }


   return IsTouch(shift);
}
