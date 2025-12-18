#include "ArrayRedBull_M15_120_MediumVol.mqh"
#include "ArrayAquaBull_M15_120_MediumVol.mqh"
#include "ArrayMagentaBull_M15_120_MediumVol.mqh"
#include "ArrayBlueBull_M15_120_MediumVol.mqh"
#include "ArrayGoldBull_M15_120_MediumVol.mqh"
#include "ArrayPurpleBull_M15_120_MediumVol.mqh"


class CRedBull_M15_120_MediumVol : public CRedBull
{
   public: CRedBull_M15_120_MediumVol(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,bool isDraw = true,int widthDraw = 1);

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
};


bool CRedBull_M15_120_MediumVol::IsConditionFinish(int shift = 0)
{
   if(!_isStart)
      return false;

   if(_MA.CountBarsUnderMA(20, shift) < 1)
      return false;

   int countBar = Bars(Symbol(),_timeFrame,_dtStart,_arrayGreenDayBull.At(_arrayGreenDayBull.Total() - 1).dtPenetraition);

   if(_arrayGreenDayBull.At(_arrayGreenDayBull.Total() - 1).dtPenetraition > _dtStart)
      if(countBar > 4 * 24 * 2 && IsConditionStart())
         if(IsTouchLowerTop())
            return true;

   bool result;
   int shiftDay = iBarShift(_Symbol,PERIOD_D1,iTime(_Symbol,_timeFrame,1 + shift));
   result = m_BB.Lower(1 + shift) - PointATR(120, 1 + shiftDay) > iClose(Symbol(),_timeFrame,1 + shift);
   result = result || m_BB.Lower(1 + shift) - PointATR(200, 1 + shiftDay) > iLow(Symbol(),_timeFrame,1 + shift);

   if(_arrayGreenDayBear.Total() > 0)
   {
      int countGreensDays = _arrayGreenDayBear.Total();
      CGreenDayBear lastGreenDayBear = _arrayGreenDayBear.At(countGreensDays - 1);
      int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBear.dtStartGreenDay,iTime(Symbol(),_timeFrame,1));
      result = result || (indexStart == 1 + shift);
   }

   CArrayRed* arrayWaveBack = ((CArrayRed*)_headArray).GetArrayWaveBack();
   CRed *lastWaveBack = arrayWaveBack.At(arrayWaveBack.Total() - 1);
   result = result || lastWaveBack.IsConditionStartForLastCalc(shift);

   return result;
}


bool CRedBull_M15_120_MediumVol::IsConditionStart(int shift = 0)
{
   CGreenDayBull *lastGreenDayBull = _arrayGreenDayBull.At(_arrayGreenDayBull.Total() - 1);

   if(m_BB.MA(1 + shift) < iClose(Symbol(),_timeFrame,1 + shift))
      if(MathAbs(m_BB.MA(1 + shift) - m_BB.MA(m_BB.IndexMaxMA(m_BB.IndexMinMA(100,1 + shift),1 + shift))) < PointATR(10))
         if(m_BB.MA(1 + shift) - m_BB.MA(m_BB.IndexMinMA(100,1 + shift)) > PointATR(160))
            return true;

   int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBull.dtStartGreenDay,iTime(Symbol(),_timeFrame,1));

   if(!lastGreenDayBull.GetIsFinish())
         if(lastGreenDayBull.H1(shift) > PointATR(450))
            return true;


   return false;
}


CRedBull_M15_120_MediumVol::CRedBull_M15_120_MediumVol(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,bool isDraw = true,int widthDraw = 1):
CRedBull(arrayGreenDayBull,arrayGreenDayBear,ma,isDraw,widthDraw )
{
   GraphicsSettingsStruct gss = _graphicsSettingsStruct;

   gss._objname = "Aqua";
   gss._colorDraw = clrAqua;
   _arraySubWaveAqua = new CArrayAquaBull_M15_120_MediumVol(gss,GetPointer(this));

   gss._objname = "Magenta";
   gss._colorDraw = clrMagenta;
   _arraySubWaveMagenta = new CArrayMagentaBull_M15_120_MediumVol(gss,GetPointer(this));

   gss._objname = "Blue";
   gss._colorDraw = clrBlue;
   _arraySubWaveBB = new CArrayBlueBull_M15_120_MediumVol(gss,m_BB,GetPointer(this));

   gss._objname = "Gold";
   gss._colorDraw = clrGold;
   _arraySubWaveMA = new CArrayGoldBull_M15_120_MediumVol(gss,_MA,GetPointer(this));
}