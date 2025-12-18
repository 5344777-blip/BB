#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"

//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"

class CTrailingBackSpecialM5 : public CParentTrailingBB
{
   public: CTrailingBackSpecialM5(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};

 
void CTrailingBackSpecialM5::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CBackSpecialM5GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CBackSpecialM5USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CBackSpecialM5EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CBackSpecialM5EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CBackSpecialM5BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CBackSpecialM5AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CBackSpecialM5ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CBackSpecialM5EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CBackSpecialM5DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CBackSpecialM5GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CBackSpecialM5NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CBackSpecialM5NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CBackSpecialM5NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CBackSpecialM5SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CBackSpecialM5SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CBackSpecialM5TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CBackSpecialM5USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CBackSpecialM5WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CBackSpecialM5GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingBackSpecialM5::CTrailingBackSpecialM5(CConfig* paramExpert) : CParentTrailingBB()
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


bool CTrailingBackSpecialM5::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   tp = MathMin(tp,bb_120_M5.Upper(1) - PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBull *waveDeal = wave;
   CGreenDayBullAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

//   CCustomBB* bb_120_M5H1 = ExtExpert.GetBB_480_M15();
//   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120_M5.Upper(1) - PointATR(20));
   }

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   bool isNewContinueGreen = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < continueGreenDeal.Start())
   {
      greenDeal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
      continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;

      i++;
      isNewContinueGreen = true;
      while(continueGreenDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         greenDeal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
         i = 1;
         continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
      }
   }

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M5,continueGreen.Start());

   if(continueGreenPosition > _paramExpert.GetSetParam().barsMA && bb_120_M5.CountBarsOverMA(indexPosition,1) <= 2)
   {
      if((bb_120_M5.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0)) ||(bb_120_M5.Lower(indexPosition) > iOpen(_Symbol,PERIOD_CURRENT,0)))
      {
         PositionClose(position);
         return true;
      }

      tp = bb_120_M5.Middle(1) - PointATR(20);
   }

//   if(_TP1._mode == _PRINT)
//   {
//      _TP1.CheckLong(position, _optTP);
//      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
//      {
//         _TP1.WriteValueFilterTP(position,continueGreenDeal.Length());
//      }
//      return false;
//   }
//
//   if(_TP1._mode == _SAGTP)
//   {
//      double tpSAGON = _TP1.GetTPForLongForSagon(position, _optTP);
//      if(tpSAGON > -1)
//      {
//         tp = tpSAGON;
//      }
//      return true;
//   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

//   if(_TP1._mode == _SP)
//   {
//      double tpBase = bb_120_M5.Middle(1) + bb_120_M5.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//
//      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      if(continueGreenPosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(iOpen(_Symbol,PERIOD_CURRENT,0) > bb_120_M5.Middle(1) + bb_120_M5.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//      tp = MathMin(tp,tpBase);
//   }
//
//   if(_TP1._mode == _MODEL)
//   {
//
//   }

   return false;
}


bool CTrailingBackSpecialM5::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   tp = MathMax(tp,bb_120_M5.Lower(1) + PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBear *waveDeal = wave;
   CGreenDayBearAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

//   CCustomBB* bb_120_M5H1 = ExtExpert.GetBB_480_M15();
//   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120_M5.Lower(1) + PointATR(20));
   }

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   bool isNewContinueGreen = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < continueGreenDeal.Start())
   {
      greenDeal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
      continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;

      i++;
      isNewContinueGreen = true;
      while(continueGreenDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         greenDeal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
         i = 1;
         continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
      }
   }

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M5,continueGreen.Start());

   if(continueGreenPosition > _paramExpert.GetSetParam().barsMA && bb_120_M5.CountBarsUnderMA(indexPosition,1) <= 2)
   {
      if((bb_120_M5.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0)) || (bb_120_M5.Upper(indexPosition) < iOpen(_Symbol,PERIOD_CURRENT,0)))
      {
         PositionClose(position);
         return true;
      }

      tp = bb_120_M5.Middle(1) + PointATR(20);
   }
      
//   if(_TP1._mode == _PRINT)
//   {
//      _TP1.CheckShort(position, _optTP);
//      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
//      {
//         _TP1.WriteValueFilterTP(position,continueGreenDeal.Length());
//      }
//      return false;
//   }
//
//   if(_TP1._mode == _SAGTP)
//   {
//      double tpSAGON = _TP1.GetTPForShortForSagon(position, _optTP);
//      if(tpSAGON > -1)
//      {
//         tp = tpSAGON;
//      }
//      return true;
//   }

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);

//   if(_TP1._mode == _SP)
//   {
//      double tpBase = bb_120_M5.Middle(1) - bb_120_M5.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//
//      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      if(continueGreenPosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(iOpen(_Symbol,PERIOD_CURRENT,0) < bb_120_M5.Middle(1) - bb_120_M5.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//      tp = MathMax(tp,tpBase);
//   }
//
//   if(_TP1._mode == _MODEL)
//   {
//
//   }


   return false;
}


bool CTrailingBackSpecialM5::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   int continueGreenPosition = 200;

   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M5,continueGreen.Start());

   bool touchBBLong = false;
   bool touch34Long = false;
   double minLow = INT_MAX;

   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).High() > bb_120_M5.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar(i).High() > bb_120_M5.Middle(1) + bb_120_M5.Delta(1) * 0.24)
         touch34Long = true;

      if(Bar(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   if(_TP1._mode == _SP)
   {
      sl = MathMax(sl,bb_120_M5.Lower(1) - PointATR(_paramExpert.GetSetParam().SL_filters));
   }
   else
      sl = MathMax(sl,bb_120_M5.Lower(1) - PointATR(_paramExpert.GetSetParam().SL_trade));

//   if(touch34Long)
//      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));
//
//   if(touchBBLong)
//      sl = MathMax(sl,bb_120_M5.Lower(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));
//
//   if(lastGreen != NULL)
//      if(lastGreen.GetDtStart() >= position.Time() && continueGreenPosition > 30)
//         sl = MathMax(sl,bb_120_M5.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._mode == _PRINT)
   {

   }


   return true;
}


bool CTrailingBackSpecialM5::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   int continueGreenPosition = 200;
   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M5,continueGreen.Start());

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;

   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).Low() < bb_120_M5.Lower(i) + PointATR(30))
         touchBBShort = true;

      if(Bar(i).Low() < bb_120_M5.Middle(1) - bb_120_M5.Delta(1) * 0.24)
         touch34Short = true;

      if(Bar(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   if(_TP1._mode == _SP)
   {
      sl = MathMin(sl,bb_120_M5.Upper(1) + PointATR(_paramExpert.GetSetParam().SL_filters));
   }
   else
      sl = MathMin(sl,bb_120_M5.Upper(1) + PointATR(_paramExpert.GetSetParam().SL_trade));

//   if(touch34Short)
//      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));
//      
//   if(touchBBShort)
//      sl = MathMin(sl,bb_120_M5.Upper(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));
//
//   if(lastGreen != NULL)
//      if(lastGreen.GetDtStart() >= position.Time() && continueGreenPosition > 30)
//         sl = MathMin(sl,bb_120_M5.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._mode == _PRINT)
   {

   }


   return true;
}


double CTrailingBackSpecialM5::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenLength < 1)
      return false;

   double sumGbm = 0;
   double aversumGbm = 0;
   if(continueGreenLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).Total(); i++)
      {
         sumGbm += ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(continueGreenLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).Total(); i++)
      {
         sumRf += ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(continueGreenLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).Total(); i++)
      {
         sumXgb += ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).Total();
      }
   }

   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,continueGreenLength);
      _arrLongPredRF.Add(averSumRf,continueGreenLength);
      _arrLongPredXGB.Add(averSumXgb,continueGreenLength);

      avAvSumGBM = _arrLongPredGBM.GetAverPred(continueGreenLength);
      avAvSumRF = _arrLongPredRF.GetAverPred(continueGreenLength);
      avAvSumXGB = _arrLongPredXGB.GetAverPred(continueGreenLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,continueGreenLength);
      _arrShortPredRF.Add(averSumRf,continueGreenLength);
      _arrShortPredXGB.Add(averSumXgb,continueGreenLength);

      avAvSumGBM = _arrShortPredGBM.GetAverPred(continueGreenLength);
      avAvSumRF = _arrShortPredRF.GetAverPred(continueGreenLength);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(continueGreenLength);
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
