#include "..\AreaWave.mqh"


class CMagentaBear: public CAreaWave
{
   public: CMagentaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMagentaBear(){};
   public: ~CMagentaBear();

   private: virtual bool IsConditionSpecial(int shift = 0);

   public: virtual void SetStart(int shift = 0);

   protected: int _trueNumber;
   public: int TrueNumber(){return _trueNumber;};
   public: virtual bool IsConditionIncTrueNumber() = 0;
   public: int GetNumbersBeginningGreenDay();
};


CMagentaBear::CMagentaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
   _trueNumber = 1;
}


CMagentaBear::~CMagentaBear()
{
}


bool CMagentaBear::IsConditionSpecial(int shift = 0)
{
   return false;
}


void CMagentaBear::SetStart(int shift = 0)
{
   CAreaWave::SetStart(shift);
   CArrayMagentaBear* h = (CArrayMagentaBear*) (_headArray);

   if(h.Total() > 0)
   {
      if(h.At(h.Total() - 1).IsConditionIncTrueNumber())
         _trueNumber = h.At(h.Total() - 1).TrueNumber() + 1;
      else
         _trueNumber = h.At(h.Total() - 1).TrueNumber();
   }

   if(_isDraw)
      DrawNumber(shift + 2, _timeFrame, clrMagenta,100, "trueNum = " + IntegerToString(_trueNumber), "trueNum" + TimeToString(_dtStart));
}


int CMagentaBear::GetNumbersBeginningGreenDay()
{
   datetime dtMFinish = iTime(_Symbol, _timeFrame,1);
   if(_isFinish)
      dtMFinish = _dtFinish;

   datetime dtMStart = _dtStart;
   datetime dtGStart = dtMFinish;

   int result = 0;
   CRed *headWave = (CRed*)_headArray._headRedWave;
   int totalGreenDay = headWave.TotalGreenDays();
   for(int i = totalGreenDay - 1; i >= 0; i--)
   {
      dtGStart = headWave.GetGreenDay(i).dtStartGreenDay;
      if(dtGStart < dtMStart)
         break;

      if(dtGStart < dtMFinish)
         result++;
   }

   return result;
};
