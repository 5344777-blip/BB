#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"

//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"

class CTrailingBreak : public CParentTrailingBB
{
   public: CTrailingBreak(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};

void CTrailingBreak::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CBreakGBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CBreakUSDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CBreakEURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CBreakEURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CBreakBTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CBreakAUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CBreakETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CBreakEURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CBreakDAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CBreakGOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CBreakNIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CBreakNQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CBreakNZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CBreakSILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CBreakSPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CBreakTESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CBreakUSDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CBreakWTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CBreakGBPJPY_TP1(TP1);
      return;
   }
}

CTrailingBreak::CTrailingBreak(CConfig* paramExpert) : CParentTrailingBB()
{
   _paramExpert = paramExpert;

   _optTP = paramExpert.GetSetParam().curr_TP;
   _optSL = paramExpert.GetSetParam().curr_SL;
   _optBorder = paramExpert.GetSetParam().SL_Border;

   CreatNewFields();

   if(InpSymbol == AUDUSD)
   {

      return;
    }

   if(InpSymbol == BTCUSD)
   {

      return;
    }

   if(InpSymbol == ETHUSD)
   {

      return;
    }

   if(InpSymbol == EURCHF)
   {

      return;
    }

   if(InpSymbol == EURGBP)
   {

      return;
    }

   if(InpSymbol == EURUSD)
   {

      return;
   }

   if(InpSymbol == GBPJPY)
   {

      return;
   }

   if(InpSymbol == GBPUSD)
   {

      return;
   }

   if(InpSymbol == GOLD)
   {

      return;
   }

   if(InpSymbol == USDCAD)
   {

      return;
   }

   if(InpSymbol == USDJPY)
   {

      return;
   }

   if(InpSymbol == EURGBP)
   {

      return;
   }

   if(InpSymbol == AUDUSD)
   {

      return;
   }
}


bool CTrailingBreak::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   double openPrice = position.PriceOpen();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CArraySubWave* arrayPurpleDeal = arrayPurple;
   CAreaWave* purpleDeal = purple;

   if(purple == NULL)
      return false;

   if(_TP1._mode == _SP)
         return true;

   if(indexPosition >= _paramExpert.GetSetParam().TakeClose && IsDayHighBarsM15(1))
      PositionClose(position);

// TRAIL

   if(Bar(1).High() - bb_120.Upper(indexPosition) > PointATR(_paramExpert.GetSetParam().trVal_1) && Bar(1).ShadeHigh() > PointATR(_paramExpert.GetSetParam().trTake_1) && IsDayHighBarsM15(1) && indexPosition > 15)
      PositionClose(position);
   //2
   if(indexPosition > _paramExpert.GetSetParam().trVal_2 && BB_120H1.CountBarsOverMA(indexPosition,1) == 0)
      tp = MathMin(tp,BB_120H1.Middle(1) + PointATR(_paramExpert.GetSetParam().trTake_2));
   //3
   if(indexPosition >= _paramExpert.GetSetParam().trVal_3 && BB_120H1.CountBarsOverUpper(indexPosition,1) == 0)
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(_paramExpert.GetSetParam().trTake_3));
   //4
   if(BB_120H1.Upper(indexPosition) - bb_120.Upper(indexPosition) > PointATR(_paramExpert.GetSetParam().trVal_4))
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(_paramExpert.GetSetParam().trTake_4));
   //5
   if(indexPosition == 1 && (wave != NULL) && wave.Into() && wave.Height() > PointATR(_paramExpert.GetSetParam().trVal_5))
        tp = MathMin(tp,bb_120.Upper(indexPosition) + PointATR(_paramExpert.GetSetParam().trTake_5));
   //6
   if(RSIBull(indexPosition + 1,1) < _paramExpert.GetSetParam().trVal_6 && IsDayHighBarsM15(1) && indexPosition > _paramExpert.GetSetParam().trTake_6)
      PositionClose(position);


   //bool isNewPurple = false;
   //int i = 2;
   //while(position.Time() < purpleDeal.Start())
   //{
   //   purpleDeal = arrayPurpleDeal.At(arrayPurpleDeal.Total() - i);
   //   i++;
   //   isNewPurple = true;
   //}

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
   
   if(tp < Bar(1).Close())
      PositionClose(position);


   return false;
}


bool CTrailingBreak::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   double openPrice = position.PriceOpen();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CArraySubWave* arrayPurpleDeal = arrayPurple;
   CAreaWave* purpleDeal = purple;
   
   if(purple == NULL)
      return false;

   if(_TP1._mode == _SP)
      return true;

   if(indexPosition >= _paramExpert.GetSetParam().TakeClose && IsDayLowBarsM15(1))
      PositionClose(position);

///// TRAIL

   //1
   if(bb_120.Lower(indexPosition) - Bar(1).Low() > PointATR(_paramExpert.GetSetParam().trVal_1) && Bar(1).ShadeLow() > PointATR(_paramExpert.GetSetParam().trTake_1) && IsDayLowBarsM15(1) && indexPosition > 15)
      PositionClose(position);
   //2
   if(indexPosition > _paramExpert.GetSetParam().trVal_2 && BB_120H1.CountBarsUnderMA(indexPosition,1) == 0)
      tp = MathMax(tp,BB_120H1.Middle(1) - PointATR(_paramExpert.GetSetParam().trTake_2));
   //3
   if(indexPosition > _paramExpert.GetSetParam().trVal_3 && BB_120H1.CountBarsUnderLower(indexPosition,1) == 0)
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(_paramExpert.GetSetParam().trTake_3));
   //4
   if(bb_120.Lower(indexPosition) - BB_120H1.Lower(indexPosition) > PointATR(_paramExpert.GetSetParam().trVal_4))
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(_paramExpert.GetSetParam().trTake_4));
   //5+++
   if(indexPosition == 1 && (wave != NULL) && wave.Into() && wave.Height() > PointATR(_paramExpert.GetSetParam().trVal_5))
        tp = MathMax(tp,bb_120.Lower(indexPosition) - PointATR(_paramExpert.GetSetParam().trTake_5));
   //6
   if(RSIBear(indexPosition + 1,1) < _paramExpert.GetSetParam().trVal_6 && IsDayLowBarsM15(1) && indexPosition > _paramExpert.GetSetParam().trTake_6)
      PositionClose(position);

   //bool isNewPurple = false;
   //int i = 2;
   //while(position.Time() < purpleDeal.Start())
   //{
   //   purpleDeal = arrayPurpleDeal.At(arrayPurpleDeal.Total() - i);
   //   i++;
   //   isNewPurple = true;
   //}

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);

   if(tp > Bar(1).Close())
      PositionClose(position);


   return false;
}


bool CTrailingBreak::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double price = position.PriceCurrent();
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   bool touch_1_Long = false;
   bool touch_2_Long = false;

   for(int i = 1; i <= indexPosition; i++)
   {
      if(Bar(i).High() > bb_120.Upper(indexPosition + 1) + PointATR(300))
         touch_1_Long = true;
         
      if(Bar(i).High() > bb_120.Upper(indexPosition + 1) + PointATR(500))
         touch_2_Long = true;
   }

   sl = MathMax(sl,bb_120.Upper(indexPosition) - PointATR(_paramExpert.GetSetParam().curr_SL));

   if(Bar(1).Close() < bb_120.Middle(1) + 0.2 * bb_120.Delta(1) - PointATR(20))
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;

// TRAILING AND DYNAMIC STOP FOR TRADE

   if(touch_1_Long)
      sl = MathMax(sl,bb_120.Upper(indexPosition + 1) - PointATR(_paramExpert.GetSetParam().SLTouch_1));

   if(touch_2_Long)
      sl = MathMax(sl,bb_120.Upper(indexPosition + 1) - PointATR(_paramExpert.GetSetParam().SLTouch_2));

   if(indexPosition >= 10)
      sl = MathMax(sl,bb_120.Upper(1) - PointATR(_paramExpert.GetSetParam().SLBB1));

   if(indexPosition >= 30)
      sl = MathMax(sl,bb_120.Upper(1) - PointATR(_paramExpert.GetSetParam().SLBB2));

   if(sl > Bar(1).Close())
      PositionClose(position);


   return true;
}


bool CTrailingBreak::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   double price = position.PriceCurrent();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   bool touch_1_Short = false;
   bool touch_2_Short = false;

   for(int i = 1; i <= indexPosition; i++)
   {
      if(Bar(i).Low() < bb_120.Lower(indexPosition + 1) - PointATR(300))
         touch_1_Short = true;
         
      if(Bar(i).Low() < bb_120.Lower(indexPosition + 1) - PointATR(500))
         touch_2_Short = true;
   }

   sl = MathMin(sl,bb_120.Lower(indexPosition) + PointATR(_paramExpert.GetSetParam().curr_SL));

   if(Bar(1).Close() > bb_120.Middle(1) - 0.2 * bb_120.Delta(1) + PointATR(20))
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;

// TRAILING AND DYNAMIC STOP FOR TRADE

   if(touch_1_Short)
      sl = MathMin(sl,bb_120.Lower(indexPosition + 1) + PointATR(_paramExpert.GetSetParam().SLTouch_1));
      
   if(touch_2_Short)
      sl = MathMin(sl,bb_120.Lower(indexPosition + 1) + PointATR(_paramExpert.GetSetParam().SLTouch_2));
      
   if(indexPosition >= 10)
      sl = MathMin(sl,bb_120.Lower(1) + PointATR(_paramExpert.GetSetParam().SLBB1));

   if(indexPosition >= 30)
      sl = MathMin(sl,bb_120.Lower(1) + PointATR(_paramExpert.GetSetParam().SLBB2));

   if(sl < Bar(1).Close())
      PositionClose(position);


   return true;
}


double CTrailingBreak::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else
   {
      return false;
   }

   if (purpleLength < 1)
      return false;

   double sumGbm = 0;
   double aversumGbm = 0;
   if(purpleLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total(); i++)
      {
         sumGbm += ((CModel*)((CArrayObj*)_arrayGBM.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(purpleLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total(); i++)
      {
         sumRf += ((CModel*)((CArrayObj*)_arrayRF.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(purpleLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total(); i++)
      {
         sumXgb += ((CModel*)((CArrayObj*)_arrayXGB.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total();
      }
   }

   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,purpleLength);
      _arrLongPredRF.Add(averSumRf,purpleLength);
      _arrLongPredXGB.Add(averSumXgb,purpleLength);

      avAvSumGBM = _arrLongPredGBM.GetAverPred(purpleLength);
      avAvSumRF = _arrLongPredRF.GetAverPred(purpleLength);
      avAvSumXGB = _arrLongPredXGB.GetAverPred(purpleLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,purpleLength);
      _arrShortPredRF.Add(averSumRf,purpleLength);
      _arrShortPredXGB.Add(averSumXgb,purpleLength);

      avAvSumGBM = _arrShortPredGBM.GetAverPred(purpleLength);
      avAvSumRF = _arrShortPredRF.GetAverPred(purpleLength);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(purpleLength);
   }

   if(InpSymbol == GBPUSD)
   {
      return ((avAvSumGBM + avAvSumRF + avAvSumXGB) / 3);
   }

   if(InpSymbol == AUDUSD)
   {

   }

   if(InpSymbol == BTCUSD)
   {

   }

   if(InpSymbol == ETHUSD)
   {

   }

   if(InpSymbol == EURCHF)
   {

   }

   if(InpSymbol == EURUSD)
   {

   }

   if(InpSymbol == EURGBP)
   {

   }

   if(InpSymbol == GBPJPY)
   {

   }

   if(InpSymbol == GOLD)
   {

   }

   if(InpSymbol == USDCAD)
   {

   }

   if(InpSymbol == USDJPY)
   {

   }


   return false;
}
