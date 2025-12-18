#include "..\..\..\..\..\Core\Wave\AreaWave.mqh"


class COrangeBull_M30_120_MediumVol : public CAreaWave
{
   public: COrangeBull_M30_120_MediumVol();
   public: COrangeBull_M30_120_MediumVol(const  GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBull);
   public: ~COrangeBull_M30_120_MediumVol(){};

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


COrangeBull_M30_120_MediumVol::COrangeBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBull):
CAreaWave(graphicsSettingsStruct,arrayOrangeBull)
{

}


bool COrangeBull_M30_120_MediumVol::IsConditionStart(int shift = 0)
{
   CArrayOrangeBull* headArray = (CArrayOrangeBull*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   double highMA1000 = INT_MIN;
   double lowMA500 = INT_MAX;
   for(int i = 1;i < 100 ;i++)
   {
      highMA1000 = MathMax(BB.Middle(i * 10 + shift),highMA1000);
      if(i < 50)
         lowMA500 = MathMin(BB.Middle(i * 10 + shift),lowMA500);
   }

   if(!IsStart() && highMA1000 - BB.Middle(1 + shift) > PointATR(700, shiftDay) && BB.Middle(1 + shift) - lowMA500 < PointATR(900, shiftDay))
      if(IsTouch(shift))
      {
          return true;
      }


   return false;
}


bool COrangeBull_M30_120_MediumVol::IsConditionFinish(int shift=0)
{
   CArrayOrangeBull* headArray = (CArrayOrangeBull*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(iLow(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) - PointATR(130, shiftDay))
      if(Length(shift) > 10)
         return true;

   if(iClose(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) - PointATR(80, shiftDay))
      if(Length(shift) > 10)
         return true;


   return false;
}


bool COrangeBull_M30_120_MediumVol::IsTouch(int shift = 0)
{
   CArrayOrangeBull* headArray = (CArrayOrangeBull*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   datetime dtCurrent = iTime(_Symbol, _timeFrame, 1 + shift);
   int indexTouchLowerTop = BB.IndexTouchLowerTop(shift, 1000,20);
   datetime dtTouchLowerTop = iTime(_Symbol, _timeFrame, indexTouchLowerTop + shift);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Middle(1 + shift) + 0.22 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 28)
      return true;

   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) - PointATR(130, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 75)
      return true;

   if(iHigh(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) - PointATR(50, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 75)
      return true;


   return false;
}
