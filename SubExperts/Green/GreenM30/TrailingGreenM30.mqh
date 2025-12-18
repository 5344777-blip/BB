#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseGreenM30.mqh"


class CTrailingGreenM30 : public CParentTrailingBB
{
   public: CTrailingGreenM30(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingGreenM30::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CGreenM30GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CGreenM30USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CGreenM30EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CGreenM30EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CGreenM30BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CGreenM30AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CGreenM30ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CGreenM30EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CGreenM30GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CGreenM30NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CGreenM30NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CGreenM30NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CGreenM30SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CGreenM30SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CGreenM30USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CGreenM30WTI_TP1(TP1);
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CGreenM30GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingGreenM30::CTrailingGreenM30(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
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


bool CTrailingGreenM30::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   tp = MathMin(tp,bb_120.Upper(1) + PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   CRedBull *waveDeal = wave;
   CGreenDayBullAdvanced *GreenM30Deal = GreenM30;
   CArea *continueGreenM30Deal = continueGreenM30;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int CountStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120.Upper(1) - PointATR(20));
   }

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return  false;

   bool isNewContinueGreenM30 = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < continueGreenM30Deal.Start())
   {
      GreenM30Deal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
      continueGreenM30Deal = (GreenM30Deal != NULL) ? GreenM30Deal.GetContinue() : NULL;

      i++;
      isNewContinueGreenM30 = true;
      while(continueGreenM30Deal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         GreenM30Deal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
         i = 1;
         continueGreenM30Deal = (GreenM30Deal != NULL) ? GreenM30Deal.GetContinue() : NULL;
      }
   }

   int continueGreenM30Position = iBarShift(_Symbol,PERIOD_M15,continueGreenM30.Start());

//   if(continueGreenM30Position > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsOverMA(indexPosition,1) <= 2)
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
         _TP1.WriteValueFilterTP(position,continueGreenM30Deal.Length());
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

      if(continueGreenM30Position > _paramExpert.GetSetParam().barsMA)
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


bool CTrailingGreenM30::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{
   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   tp = MathMax(tp,bb_120.Lower(1) + PointATR(10));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   CRedBear *waveDeal = wave;
   CGreenDayBearAdvanced *GreenM30Deal = GreenM30;
   CArea *continueGreenM30Deal = continueGreenM30;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int CountStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120.Lower(1) + PointATR(20));
   }

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return  false;

   bool isNewContinueGreenM30 = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < continueGreenM30Deal.Start())
   {
      GreenM30Deal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
      continueGreenM30Deal = (GreenM30Deal != NULL) ? GreenM30Deal.GetContinue() : NULL;

      i++;
      isNewContinueGreenM30 = true;
      while(continueGreenM30Deal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         GreenM30Deal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
         i = 1;
         continueGreenM30Deal = (GreenM30Deal != NULL) ? GreenM30Deal.GetContinue() : NULL;
      }
   }

   int continueGreenM30Position = iBarShift(_Symbol,PERIOD_M15,continueGreenM30.Start());

//   if(continueGreenM30Position > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 2)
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
         _TP1.WriteValueFilterTP(position,continueGreenM30Deal.Length());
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

      if(continueGreenM30Position > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 2)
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


bool CTrailingGreenM30::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);
   int continueGreenM30Position = 200;

   if(continueGreenM30 != NULL)
      continueGreenM30Position = iBarShift(_Symbol,PERIOD_M15,continueGreenM30.Start());

   bool touchBBLong = false;
   bool touch34Long = false;
   double minLow = INT_MAX;

   for(int i = 1; i <= continueGreenM30Position; i++)
   {
      if(Bar(i).High() > bb_120.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar(i).High() > bb_120.Middle(1) + bb_120.Delta(1) * 0.24)
         touch34Long = true;

      if(Bar(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   sl = MathMax(sl,bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Long)
      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBLong)
      sl = MathMax(sl,bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));

   //if(lastGreenM30 != NULL)
   //   if(lastGreenM30.GetDtStart() >= position.Time() && continueGreenM30Position > 30)
   //      sl = MathMax(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {

   }


   return true;
}


bool CTrailingGreenM30::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);
   int continueGreenM30Position = 200;

   if(continueGreenM30 != NULL)
      continueGreenM30Position = iBarShift(_Symbol,PERIOD_M15,continueGreenM30.Start());

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;

   for(int i = 1; i <= continueGreenM30Position; i++)
   {
      if(Bar(i).Low() < bb_120.Lower(i) + PointATR(30))
         touchBBShort = true;

      if(Bar(i).Low() < bb_120.Middle(1) - bb_120.Delta(1) * 0.24)
         touch34Short = true;

      if(Bar(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   sl = MathMin(sl,bb_120.Upper(1) + PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Short)
      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBShort)
      sl = MathMin(sl,bb_120.Upper(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));

   //if(lastGreenM30 != NULL)
   //   if(lastGreenM30.GetDtStart() >= position.Time() && continueGreenM30Position > 30)
   //      sl = MathMin(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._modeNEW == _PRINT)
   {

   }


   return true;
}


double CTrailingGreenM30::CheckModels(string direct)
{
   int continueGreenM30Length = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenM30Length < 1)
      return false;

   if(InpSymbol == GBPUSD)
   {
      if (continueGreenM30Length < 1)
         return false;

      if (continueGreenM30Length > _arrayGBM.Total())
         return false;

      if (continueGreenM30Length > _arrayRF.Total())
         return false;

      if (continueGreenM30Length > _arrayXGB.Total())
         return false;

      double aversumGbm10 = 0;
      double averSumRf10 = 0;
      double averSumXgb10 = 0;
      int countJ = 0;

      for (int j = MathMax(0,continueGreenM30Length - 3); j < continueGreenM30Length; j++)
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
