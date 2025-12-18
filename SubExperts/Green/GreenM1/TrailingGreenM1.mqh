#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseGreenM1.mqh"


class CTrailingGreenM1 : public CParentTrailingBB
{
   public: CTrailingGreenM1(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingGreenM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CGreenM1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CGreenM1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CGreenM1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CGreenM1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CGreenM1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CGreenM1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CGreenM1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CGreenM1EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CGreenM1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CGreenM1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CGreenM1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CGreenM1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CGreenM1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CGreenM1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CGreenM1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CGreenM1WTI_TP1(TP1);
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CGreenM1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingGreenM1::CTrailingGreenM1(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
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


bool CTrailingGreenM1::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   tp = MathMin(tp,bb_120.Upper(1) + PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBull *waveDeal = wave;
   CGreenDayBullAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120.Upper(1) - PointATR(20));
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

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M1,continueGreen.Start());

//   if(continueGreenPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsOverMA(indexPosition,1) <= 2)
//   {
//      if((bb_120.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0)) ||(bb_120.Lower(indexPosition) > iOpen(_Symbol,PERIOD_CURRENT,0)))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = bb_120.Middle(1) - PointATR(20);
//   }

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckLong(position, _optTP);
      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
      {
         _TP1.WriteValueFilterTP(position,continueGreenDeal.Length());
      }
      return false;
   }

   if(_TP1._modeNEW == _SAGTP)
   {
      //тут получаем новое TP
      double tpSAGON = _TP1.GetTPForLongForSagon(position, _optTP);
      if(tpSAGON > -1)
      {
         tp = tpSAGON;
      }
      return true;
   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

   if(_TP1._modeNEW == _SP)
   {
      double tpBase = bb_120.Middle(1) + bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;

      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
      {
         PositionClose(position);
         return true;
      }

      if(continueGreenPosition > _paramExpert.GetSetParam().barsMA)
      {
         if(bb_120.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0))
         {
            PositionClose(position);
            return true;
         }
      }

      tp = MathMin(tp,tpBase);
   }

   if(_TP1._modeNEW == _MODEL)
   {

   }

   return false;
}


bool CTrailingGreenM1::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{
   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   tp = MathMax(tp,bb_120.Lower(1) + PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBear *waveDeal = wave;
   CGreenDayBearAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120.Lower(1) + PointATR(20));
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

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M1,continueGreen.Start());

//   if(continueGreenPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 2)
//   {
//      if((bb_120.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0)) || (bb_120.Upper(indexPosition) < iOpen(_Symbol,PERIOD_CURRENT,0)))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = bb_120.Middle(1) + PointATR(20);
//   }

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckShort(position, _optTP);
      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
      {
         _TP1.WriteValueFilterTP(position,continueGreenDeal.Length());
      }
      return false;
   }

   if(_TP1._modeNEW == _SAGTP)
   {
      //тут получаем новое TP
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
      double tpBase = bb_120.Middle(1) - bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;

      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
      {
         PositionClose(position);
         return true;
      }

      if(continueGreenPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 2)
      {
         if(bb_120.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0))
         {
            PositionClose(position);
            return true;
         }
      }

      tp = MathMax(tp,tpBase);
   }

   if(_TP1._modeNEW == _MODEL)
   {

   }


   return false;
}


bool CTrailingGreenM1::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);
   int continueGreenPosition = 200;

   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M1,continueGreen.Start());

   bool touchBBLong = false;
   bool touch34Long = false;
   double minLow = INT_MAX;

   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar_M1(i).High() > bb_120.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar_M1(i).High() > bb_120.Middle(1) + bb_120.Delta(1) * 0.24)
         touch34Long = true;

      if(Bar_M1(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   sl = MathMax(sl,bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Long)
      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBLong)
      sl = MathMax(sl,bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));

   //if(lastGreen != NULL)
   //   if(lastGreen.GetDtStart() >= position.Time() && continueGreenPosition > 30)
   //      sl = MathMax(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {

   }


   return true;
}


bool CTrailingGreenM1::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);
   int continueGreenPosition = 200;

   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M1,continueGreen.Start());

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;

   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar_M1(i).Low() < bb_120.Lower(i) + PointATR(30))
         touchBBShort = true;

      if(Bar_M1(i).Low() < bb_120.Middle(1) - bb_120.Delta(1) * 0.24)
         touch34Short = true;

      if(Bar_M1(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   sl = MathMin(sl,bb_120.Upper(1) + PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Short)
      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBShort)
      sl = MathMin(sl,bb_120.Upper(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));

   //if(lastGreen != NULL)
   //   if(lastGreen.GetDtStart() >= position.Time() && continueGreenPosition > 30)
   //      sl = MathMin(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {

   }


   return true;
}


double CTrailingGreenM1::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if(InpSymbol == GBPUSD)
   {
      if (continueGreenLength < 1)
         return false;

      if (continueGreenLength > _arrayGBM.Total())
         return false;

      if (continueGreenLength > _arrayRF.Total())
         return false;

      if (continueGreenLength > _arrayXGB.Total())
         return false;

      double aversumGbm10 = 0;
      double averSumRf10 = 0;
      double averSumXgb10 = 0;
      int countJ = 0;

      for (int j = MathMax(0,continueGreenLength - 3); j < continueGreenLength; j++)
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

   if(InpSymbol == DAX)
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
