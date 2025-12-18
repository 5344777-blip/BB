#include "..\..\..\..\..\Core\Wave\AreaWave.mqh"


class COrangeBear_M5_120_HighVol : public CAreaWave
{
   public: COrangeBear_M5_120_HighVol();
   public: COrangeBear_M5_120_HighVol(const  GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBear);
   public: ~COrangeBear_M5_120_HighVol(){};

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


COrangeBear_M5_120_HighVol::COrangeBear_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBear):
CAreaWave(graphicsSettingsStruct,arrayOrangeBear)
{

}


bool COrangeBear_M5_120_HighVol::IsConditionStart(int shift = 0)
{
   CArrayOrangeBear* headArray = (CArrayOrangeBear*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   double lowMA1000 = INT_MAX;
   double highMA500 = INT_MIN;
   for(int i = 1;i < 100 ;i++)
   {
      lowMA1000 = MathMin(BB.Middle(i * 10 + shift),lowMA1000);
      if(i < 50)
         highMA500 = MathMax(BB.Middle(i * 10 + shift),highMA500);
   }

   //if(!IsStart() && BB.Middle(1 + shift) - lowMA1000 > PointATR(800, shiftDay) && highMA500 - BB.Middle(1 + shift) < PointATR(500, shiftDay))
   //   if(IsTouch(shift))
   //   {
   //       return true;
   //   }


   return false;
}


bool COrangeBear_M5_120_HighVol::IsConditionFinish(int shift = 0)
{
   CArrayOrangeBear* headArray = (CArrayOrangeBear*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

//   if(iHigh(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) + PointATR(100, shiftDay))
//      return true;
//
//   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) + PointATR(40, shiftDay))
//      return true;


   return false;
}


bool COrangeBear_M5_120_HighVol::IsTouch(int shift = 0)
{
   CArrayOrangeBear* headArray = (CArrayOrangeBear*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   datetime dtCurrent = iTime(_Symbol, _timeFrame, 1 + shift);
   int indexTouchUpperBottom = BB.IndexTouchUpperBottom(shift, 1000,30);
   datetime dtTouchUpperBottom = iTime(_Symbol, _timeFrame, indexTouchUpperBottom + shift);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

//   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Middle(1 + shift) - 0.32 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 35)
//      return true;
//
//   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Middle(1 + shift) - 0.28 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 15)
//      return true;
//
//   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Lower(1 + shift) + PointATR(40, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 80)
//      return true;
//
//   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Lower(1 + shift) + PointATR(50, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 50)
//      return true;
//
//   if(iLow(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) + PointATR(20, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 80)
//      return true;


   return false;
}
