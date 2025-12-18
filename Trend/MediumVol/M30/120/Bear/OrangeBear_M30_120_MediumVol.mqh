#include "..\..\..\..\..\Core\Wave\AreaWave.mqh"


class COrangeBear_M30_120_MediumVol : public CAreaWave
{
   public: COrangeBear_M30_120_MediumVol();
   public: COrangeBear_M30_120_MediumVol(const  GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBear);
   public: ~COrangeBear_M30_120_MediumVol(){};

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


COrangeBear_M30_120_MediumVol::COrangeBear_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CArraySubWave* arrayOrangeBear):
CAreaWave(graphicsSettingsStruct,arrayOrangeBear)
{

}


bool COrangeBear_M30_120_MediumVol::IsConditionStart(int shift = 0)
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

   if(!IsStart() && BB.Middle(1 + shift) - lowMA1000 > PointATR(700, shiftDay) && highMA500 - BB.Middle(1 + shift) < PointATR(900, shiftDay))
      if(IsTouch(shift))
      {
          return true;
      }


   return false;
}


bool COrangeBear_M30_120_MediumVol::IsConditionFinish(int shift = 0)
{
   CArrayOrangeBear* headArray = (CArrayOrangeBear*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(iHigh(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) + PointATR(130, shiftDay))
      if(Length(shift) > 10)
         return true;

   if(iClose(_Symbol, _timeFrame, 1 + shift) > BB.Upper(1 + shift) + PointATR(80, shiftDay))
      if(Length(shift) > 10)
         return true;


   return false;
}


bool COrangeBear_M30_120_MediumVol::IsTouch(int shift = 0)
{
   CArrayOrangeBear* headArray = (CArrayOrangeBear*)(_headArray);
   CCustomBB* BB = headArray.GetBB();

   datetime dtCurrent = iTime(_Symbol, _timeFrame, 1 + shift);
   int indexTouchUpperBottom = BB.IndexTouchUpperBottom(shift, 1000,20);
   datetime dtTouchUpperBottom = iTime(_Symbol, _timeFrame, indexTouchUpperBottom + shift);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Middle(1 + shift) - 0.22 * (BB.Upper(1 + shift) - BB.Lower(1 + shift)) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 28)
      return true;

   if(iClose(_Symbol,_timeFrame,1 + shift) < BB.Lower(1 + shift) + PointATR(130, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 75)
      return true;

   if(iLow(_Symbol, _timeFrame, 1 + shift) < BB.Lower(1 + shift) + PointATR(50, shiftDay) && Bars(_Symbol,_timeFrame,dtTouchUpperBottom,dtCurrent) < 75)
      return true;


   return false;
}
