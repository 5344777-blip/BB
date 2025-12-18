#include "..\..\..\..\..\Core\Wave\AreaWave.mqh"


class COrangeBull_M5_120_HighVol : public CAreaWave
{
   public: COrangeBull_M5_120_HighVol();
   public: COrangeBull_M5_120_HighVol(const  GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBull);
   public: ~COrangeBull_M5_120_HighVol(){};

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


COrangeBull_M5_120_HighVol::COrangeBull_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBull):
CAreaWave(graphicsSettingsStruct,arrayOrangeBull)
{

}


bool COrangeBull_M5_120_HighVol::IsConditionStart(int shift = 0)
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

   //if(!IsStart() && highMA1000 - BB.Middle(1 + shift) > PointATR(800, shiftDay) && BB.Middle(1 + shift) - lowMA500 < PointATR(500, shiftDay))
   //   if(IsTouch(shift))
   //   {
   //       return true;
   //   }


   return false;
}


bool COrangeBull_M5_120_HighVol::IsConditionFinish(int shift=0)
{
   CArrayOrangeBull* headArray = (CArrayOrangeBull*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

//   if(iLow(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) - PointATR(100, shiftDay))
//      return true;
//
//   if(iClose(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) - PointATR(40, shiftDay))
//      return true;


   return false;
}


bool COrangeBull_M5_120_HighVol::IsTouch(int shift = 0)
{
   CArrayOrangeBull* headArray = (CArrayOrangeBull*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   datetime dtCurrent = iTime(_Symbol, _timeFrame, 1 + shift);
   int indexTouchLowerTop = BB.IndexTouchLowerTop(shift, 1000,30);
   datetime dtTouchLowerTop = iTime(_Symbol, _timeFrame, indexTouchLowerTop + shift);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

//   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Middle(1 + shift) + 0.32 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 35)
//      return true;
//
//   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Middle(1 + shift) + 0.28 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 15)
//      return true;
//
//   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) - PointATR(40, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 80)
//      return true;
//
//   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) - PointATR(50, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 50)
//      return true;
//
//   if(iHigh(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) - PointATR(20, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchLowerTop,dtCurrent) < 80)
//      return true;


   return false;
}
