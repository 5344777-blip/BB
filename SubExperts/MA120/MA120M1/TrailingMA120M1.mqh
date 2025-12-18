#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseMA120M1.mqh"


class CTrailingMA120M1 : public CParentTrailingBB
{
   public: CTrailingMA120M1(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingMA120M1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CMA120M1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CMA120M1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CMA120M1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CMA120M1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CMA120M1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CMA120M1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CMA120M1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CMA120M1EURCHF_TP1(TP1);
      return;
   }


   if(InpSymbol == DAX)
   {
      _TP1 = new CMA120M1DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CMA120M1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CMA120M1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CMA120M1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CMA120M1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CMA120M1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CMA120M1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CMA120M1TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CMA120M1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CMA120M1WTI_TP1(TP1);
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CMA120M1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingMA120M1::CTrailingMA120M1(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
{
   _paramExpert = paramExpert;

   _optTP = optTP;
   _optSL = optSL;
   _optBorder = optBorder;

   CreatNewFields();

   if(InpSymbol == GBPUSD)
   {

   }
}


bool CTrailingMA120M1::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);

   CRedBull *waveDeal = wave;
   CArrayMABull* arrayBlueDeal = arrayBlue;
   CArea* blueDeal = blue;

   if(blue == NULL || !blue.Into())
      return false;

   bool isNewBlue = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < blueDeal.Start())
   {
      blueDeal = arrayBlueDeal.At(arrayBlueDeal.Total() - i);
      i++;
      isNewBlue = true;
      while(blueDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         arrayBlueDeal = waveDeal.GetArrayBlue();
         i = 1;
         blueDeal = arrayBlueDeal.At(arrayBlueDeal.Total() - i);
      }
   }

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120_M1.Upper(1) - PointATR(20));
   }

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
      tp = MathMin(tp,bb_120_M1.Upper(1) - PointATR(60));

   int bluePosition = iBarShift(_Symbol,PERIOD_M1,blueDeal.Start());
//   if(bluePosition > _paramExpert.GetSetParam().barsMA && bb_120_M1.CountBarsOverMA(indexPosition,1) <= 2)
//   {
//      if((bb_120_M1.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0)) ||(bb_120_M1.Lower(indexPosition) > iOpen(_Symbol,PERIOD_CURRENT,0)))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = bb_120_M1.Middle(1) - PointATR(20);
//   }

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckLong(position, _optTP);
      if(blueDeal.Length() == InpNumberBarPrint)
      {
         _TP1.WriteValueFilter(blueDeal.Start(),position.Time());
      }
   }

   if(_TP1._modeNEW == _SAGTP)
   {
      double tpSAGON = _TP1.GetTPForLongForSagon(position, _optTP);
      if(tpSAGON > -1)
      {
         tp = tpSAGON;
      }
      return true;
   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

   if (_TP1._modeNEW == _SP)
   {
//      double tpBase = bb_120_M1.Middle(1) + bb_120_M1.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//
//      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      if(bluePosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(iOpen(_Symbol,PERIOD_CURRENT,0) > bb_120_M1.Middle(1) + bb_120_M1.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//      tp = MathMin(tp,tpBase);
   }

   if(_TP1._modeNEW == _MODEL)
   {

   }

   return false;
}


bool CTrailingMA120M1::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);

   CRedBear *waveDeal = wave;
   CArrayMABear* arrayBlueDeal = arrayBlue;
   CArea* blueDeal = blue;

   if(blue == NULL || !blue.Into())
      return false;

   bool isNewBlue = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < blueDeal.Start())
   {
      blueDeal = arrayBlueDeal.At(arrayBlueDeal.Total() - i);
      i++;
      isNewBlue = true;
      while(blueDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         arrayBlueDeal = waveDeal.GetArrayBlue();
         i = 1;
         blueDeal = arrayBlueDeal.At(arrayBlueDeal.Total() - i);
      }
   }

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120_M1.Lower(1) + PointATR(20));
   }

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120_M1.Lower(1) + PointATR(60));
   }

   int bluePosition = iBarShift(_Symbol,PERIOD_M1,blueDeal.Start());
//   if(bluePosition > _paramExpert.GetSetParam().barsMA && bb_120_M1.CountBarsUnderMA(indexPosition,1) <= 2)
//   {
//      if((bb_120_M1.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0)) || (bb_120_M1.Upper(indexPosition) < iOpen(_Symbol,PERIOD_CURRENT,0)))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = bb_120_M1.Middle(1) + PointATR(20);
//   }

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckShort(position, _optTP);
      if(blueDeal.Length() == InpNumberBarPrint)
      {
         _TP1.WriteValueFilter(blueDeal.Start(),position.Time());
      }
   }

   if(_TP1._modeNEW == _SAGTP)
   {
      double tpSAGON = _TP1.GetTPForShortForSagon(position, _optTP);
      if(tpSAGON > -1)
      {
         tp = tpSAGON;
      }
      return true;
   }

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);

   if(_TP1._modeNEW == _SP)
   {
//      double tpBase = bb_120_M1.Middle(1) - bb_120_M1.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//
//      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      if(bluePosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(iOpen(_Symbol,PERIOD_CURRENT,0) < bb_120_M1.Middle(1) - bb_120_M1.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//      tp = MathMax(tp,tpBase);
   }

   if(_TP1._modeNEW == _MODEL)
   {

   }

   return false;
}


bool CTrailingMA120M1::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBull *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   bool touch34Long = false;
   double minLow = INT_MAX;
   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120_M1.Upper(i) - PointATR(50))
         touchBBLong = true;

      if(Bar(i).High() > bb_120_M1.Middle(1) + bb_120_M1.Delta(1) * 0.24)
         touch34Long = true;

      if(Bar(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   sl = MathMax(sl,bb_120_M1.Middle(1) - PointATR(_paramExpert.GetSetParam().SL_filters));

//   if(touch34Long)
//      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));
//
//   if(touchBBLong)
//      sl = MathMax(sl,bb_120_M1.Middle(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMax(sl,bb_120_M1.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {
   }

   return true;
}


bool CTrailingMA120M1::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   double price = position.PriceCurrent();
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBear *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).Low() < bb_120_M1.Lower(i) + PointATR(50))
         touchBBShort = true;

      if(Bar(i).Low() < bb_120_M1.Middle(1) - bb_120_M1.Delta(1) * 0.24)
         touch34Short = true;

      if(Bar(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   sl = MathMin(sl,bb_120_M1.Middle(1) + PointATR(_paramExpert.GetSetParam().SL_filters));

//   if(touch34Short)
//      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));
//
//   if(touchBBShort)
//      sl = MathMin(sl,bb_120_M1.Middle(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMin(sl,bb_120_M1.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {
   }


   return true;
}


double CTrailingMA120M1::CheckModels(string direct)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayBlue = wave.GetArrayBlue();
      CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else
   {
      return false;
   }

   if(InpSymbol == GBPUSD)
   {
      if (blueLength < 1)
         return false;

      if (blueLength > _arrayGBM.Total())
         return false;

      if (blueLength > _arrayRF.Total())
         return false;

      if (blueLength > _arrayXGB.Total())
         return false;

      double aversumGbm10 = 0;
      double averSumRf10 = 0;
      double averSumXgb10 = 0;
      int countJ = 0;

      for (int j = MathMax(0,blueLength - 3); j < blueLength; j++)
      {
         double sumGbm = 0;
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(j)).Total(); i++)
         {
            sumGbm += ((CModel*)((CArrayObj*)_arrayGBM.At(j)).At(i)).PredictRegr(_TP1);
         }
         int countSumGbm = ((CArrayObj*)_arrayGBM.At(j)).Total();
         double aversumGbm = 0;
         if(countSumGbm > 0)
         {
            aversumGbm = sumGbm / countSumGbm;
            countJ++;
         }
         aversumGbm10 += aversumGbm;

         double sumRf = 0;
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(j)).Total(); i++)
         {
            sumRf += ((CModel*)((CArrayObj*)_arrayRF.At(j)).At(i)).PredictRegr(_TP1);
         }
         int countSumRf = ((CArrayObj*)_arrayRF.At(j)).Total();
         double averSumRf = 0;
         if(countSumRf > 0)
         {
            averSumRf = sumRf / countSumRf;
            countJ++;
         }
         averSumRf10 += averSumRf;

         double sumXgb = 0;
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(j)).Total(); i++)
         {
            sumXgb += ((CModel*)((CArrayObj*)_arrayXGB.At(j)).At(i)).PredictRegr(_TP1);
         }
         int countSumXgb = ((CArrayObj*)_arrayXGB.At(j)).Total();
         double averSumXgb = 0;
         if(countSumXgb > 0)
         {
            averSumXgb = sumXgb / countSumXgb;
            countJ++;
         }
         averSumXgb10 += averSumXgb;
      }
      if(countJ < 1)
         countJ = 1;

      return (aversumGbm10 + averSumXgb10 + averSumRf10) / countJ;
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
