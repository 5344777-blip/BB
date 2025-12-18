#include "ArrayRedBear_M15_120_HighVol.mqh"
#include "ArrayAquaBear_M15_120_HighVol.mqh"
#include "ArrayMagentaBear_M15_120_HighVol.mqh"
#include "ArrayBlueBear_M15_120_HighVol.mqh"
#include "ArrayGoldBear_M15_120_HighVol.mqh"
#include "ArrayPurpleBear_M15_120_HighVol.mqh"


class CRedBear_M15_120_HighVol : public CRedBear
{
   public: CRedBear_M15_120_HighVol(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma,bool isDraw = true,int widthDraw = 1);

   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
};


bool CRedBear_M15_120_HighVol::IsConditionFinish(int shift = 0)
{
   if(!_isStart)
      return false;

   if(_MA.CountBarsOverMA(20, shift) < 1)
      return false;

   int countBar = Bars(Symbol(),_timeFrame,_dtStart,_arrayGreenDayBear.At(_arrayGreenDayBear.Total() - 1).dtPenetraition);

   if(_arrayGreenDayBear.At(_arrayGreenDayBear.Total() - 1).dtPenetraition > _dtStart)
      if(countBar > 4 * 24 * 2 && IsConditionStart())
         if(IsTouchUpperBottom())
            return true;

   bool result;
   int shiftDay = iBarShift(_Symbol,PERIOD_D1,iTime(_Symbol,_timeFrame,1 + shift));
   result = m_BB.Upper(1 + shift) + PointATR(120, 1 + shiftDay) < iClose(Symbol(),_timeFrame,1 + shift);
   result = result || m_BB.Upper(1 + shift) + PointATR(200,1 + shiftDay) < iHigh(Symbol(),_timeFrame,1 + shift);

   if(_arrayGreenDayBull.Total() > 0)
   {
      int countGreensDays = _arrayGreenDayBull.Total();
      CGreenDayBull lastGreenDayBull = _arrayGreenDayBull.At(countGreensDays - 1);
      int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBull.dtStartGreenDay,iTime(Symbol(),_timeFrame,1));
      result = result || (indexStart == 1 + shift);
   }

   CArrayRed* arrayWaveBack = ((CArrayRed*)_headArray).GetArrayWaveBack();
   CRed *lastWaveBack = arrayWaveBack.At(arrayWaveBack.Total() - 1);
   result = result || lastWaveBack.IsConditionStartForLastCalc(shift);

   return result;
}


bool CRedBear_M15_120_HighVol::IsConditionStart(int shift = 0)
{
   CGreenDayBear *lastGreenDayBear = _arrayGreenDayBear.At(_arrayGreenDayBear.Total() - 1);

   if(_isStart)
      return false;

   if(m_BB.MA(shift) > iClose(Symbol(),_timeFrame,shift))
      if(m_BB.IndexMinMA(m_BB.IndexMaxMA(100,shift),shift) == 1)
         if(m_BB.MA(m_BB.IndexMaxMA(100,shift)) - m_BB.MA(1 + shift) > PointATR(200))
            return true;

   if(!lastGreenDayBear.GetIsFinish())
      if(lastGreenDayBear.H1(shift) > PointATR(450))
         return true;

   return false;
}


CRedBear_M15_120_HighVol::CRedBear_M15_120_HighVol(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma, bool isDraw = true,int widthDraw = 1):
CRedBear(arrayGreenDayBear,arrayGreenDayBull,ma,isDraw,widthDraw )
{
   GraphicsSettingsStruct gss = _graphicsSettingsStruct;

   gss._objname = "Aqua";
   gss._colorDraw = clrAqua;
   _arraySubWaveAqua = new CArrayAquaBear_M15_120_HighVol(gss,GetPointer(this));

   gss._objname = "Magenta";
   gss._colorDraw = clrMagenta;
   _arraySubWaveMagenta = new CArrayMagentaBear_M15_120_HighVol(gss,GetPointer(this));

   gss._objname = "Blue";
   gss._colorDraw = clrBlue;
   _arraySubWaveBB = new CArrayBlueBear_M15_120_HighVol(gss,m_BB,GetPointer(this));

   gss._objname = "Gold";
   gss._colorDraw = clrGold;
   _arraySubWaveMA = new CArrayGoldBear_M15_120_HighVol(gss,_MA,GetPointer(this));
}
