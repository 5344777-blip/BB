#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseGreen.mqh"


class CTrailingGreen : public CParentTrailingBB
{
   public: CTrailingGreen(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingGreen::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CGreenGBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CGreenUSDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CGreenEURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CGreenEURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CGreenBTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CGreenAUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CGreenETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CGreenEURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CGreenGOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CGreenNIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CGreenNQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CGreenNZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CGreenSILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CGreenSPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CGreenUSDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CGreenWTI_TP1(TP1);
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CGreenGBPJPY_TP1(TP1);
      return;
   }
}


CTrailingGreen::CTrailingGreen(CConfig* paramExpert) : CParentTrailingBB()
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


bool CTrailingGreen::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBull *waveDeal = wave;
   CGreenDayBullAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   double openPrice = position.PriceOpen();

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   tp = MathMin(tp,iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(_paramExpert.GetSetParam().curr_TP));
   
   if(_TP1._mode == _SP)
         return true;

   if(indexPosition > _paramExpert.GetSetParam().TakeClose)
      tp = bb_120.Upper(1) - PointATR(30);

   if(indexPosition >= 1.2 * _paramExpert.GetSetParam().TakeClose)
      PositionClose(position);

// TRAIL

   if(Bar(1).High() - iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) > PointATR(_paramExpert.GetSetParam().trVal_1) && Bar(1).ShadeHigh() > PointATR(_paramExpert.GetSetParam().trTake_1) && IsDayHighBarsM15(1) && indexPosition > 20)
      PositionClose(position);
   ////2
   if(indexPosition > _paramExpert.GetSetParam().trVal_2 && BB_120H1.CountBarsOverMA(indexPosition,1) == 0)
      tp = MathMin(tp,BB_120H1.Middle(1) + PointATR(_paramExpert.GetSetParam().trTake_2));
   ////3
   if(indexPosition >= _paramExpert.GetSetParam().trVal_3 && BB_120H1.CountBarsOverUpper(indexPosition,1) == 0)
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(_paramExpert.GetSetParam().trTake_3));
   ////4
   if(BB_120H1.Upper(indexPosition) - iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) > PointATR(_paramExpert.GetSetParam().trVal_4))
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(_paramExpert.GetSetParam().trTake_4));
   //5
   if(indexPosition == 1 && (wave != NULL) && wave.Into() && wave.Height() > PointATR(_paramExpert.GetSetParam().trVal_5))
        tp = MathMin(tp,iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(_paramExpert.GetSetParam().trTake_5));
   //6
   if(RSIBull(indexPosition + 1,1) < _paramExpert.GetSetParam().trVal_6 && IsDayHighBarsM15(1) && indexPosition > _paramExpert.GetSetParam().trTake_6)
      PositionClose(position);

   //if(wave.Length() >= 700)
   //   tp = MathMin(tp,openPrice + PointATR(1600));



//
//   bool isNewContinueGreen = false;
//   bool isNewWave = false;
//   int i = 2;
//   int j = 2;
//   while(position.Time() < continueGreenDeal.Start())
//   {
//      greenDeal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
//      continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
//
//      i++;
//      isNewContinueGreen = true;
//      while(continueGreenDeal == NULL)
//      {
//         waveDeal = arrayWave.At(arrayWave.Total() - j);
//         j++;
//         isNewWave = true;
//         greenDeal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
//         i = 1;
//         continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
//      }
//   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

   if(tp < Bar(1).Close())
      PositionClose(position);


   return false;
}


bool CTrailingGreen::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{
   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBear *waveDeal = wave;
   CGreenDayBearAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);
   double openPrice = position.PriceOpen();

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   tp = MathMax(tp,iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(_paramExpert.GetSetParam().curr_TP));
      
   if(_TP1._mode == _SP)
         return true;

   if(indexPosition >= _paramExpert.GetSetParam().TakeClose)
      tp = bb_120.Lower(1) + PointATR(30);

   if(continueGreenPosition >= 1.2 *_paramExpert.GetSetParam().TakeClose)
      PositionClose(position);

///// TRAIL

   //1
   if(iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - Bar(1).Low() > PointATR(_paramExpert.GetSetParam().trVal_1) && Bar(1).ShadeLow() > PointATR(_paramExpert.GetSetParam().trTake_1) && IsDayLowBarsM15(1) && indexPosition > 20)
      PositionClose(position);
   //2
   if(indexPosition > _paramExpert.GetSetParam().trVal_2 && BB_120H1.CountBarsUnderMA(indexPosition,1) == 0)
      tp = MathMax(tp,BB_120H1.Middle(1) - PointATR(_paramExpert.GetSetParam().trTake_2));
   //3
   if(indexPosition > _paramExpert.GetSetParam().trVal_3 && BB_120H1.CountBarsUnderLower(indexPosition,1) == 0)
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(_paramExpert.GetSetParam().trTake_3));
   //4
   if(iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - BB_120H1.Lower(indexPosition) > PointATR(_paramExpert.GetSetParam().trVal_4))
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(_paramExpert.GetSetParam().trTake_4));
   //5+++
   if(indexPosition == 1 && (wave != NULL) && wave.Into() && wave.Height() > PointATR(_paramExpert.GetSetParam().trVal_5))
        tp = MathMax(tp,iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(_paramExpert.GetSetParam().trTake_5));
   //6
   if(RSIBear(indexPosition + 1,1) < _paramExpert.GetSetParam().trVal_6 && IsDayLowBarsM15(1) && indexPosition > _paramExpert.GetSetParam().trTake_6)
      PositionClose(position);

   //if(wave.Length() >= 700)
   //   tp = MathMax(tp,openPrice - PointATR(1600));


//   bool isNewContinueGreen = false;
//   bool isNewWave = false;
//   int i = 2;
//   int j = 2;
//   while(position.Time() < continueGreenDeal.Start())
//   {
//      greenDeal = waveDeal.GetGreenDay(waveDeal.TotalGreenDays() - i);
//      continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
//
//      i++;
//      isNewContinueGreen = true;
//      while(continueGreenDeal == NULL)
//      {
//         waveDeal = arrayWave.At(arrayWave.Total() - j);
//         j++;
//         isNewWave = true;
//         greenDeal = waveDeal.GetGreenDay(wave.TotalGreenDays() - 1);
//         i = 1;
//         continueGreenDeal = (greenDeal != NULL) ? greenDeal.GetContinue() : NULL;
//      }
//   }

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);


   if(tp > Bar(1).Close())
      PositionClose(position);



   return false;
}


bool CTrailingGreen::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);
   int continueGreenPosition = 200;

   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   double minLow = INT_MAX;
   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();
   int special_Length = INT_MIN;

   if(isSpecial)
      special_Length = Bars(_Symbol,PERIOD_M15,continueGreen.Start(),continueGreen.Special());

   bool touch_1_Long = false;
   bool touch_2_Long = false;

   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).High() > iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(400))
         touch_1_Long = true;
         
      if(Bar(i).High() > iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(600))
         touch_2_Long = true;
   }


   sl = MathMax(sl,bb_120.Middle(1) + PointATR(_optSL));

   if(sl > Bar(1).Close())
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;
//
//// TRAILING AND DYNAMIC STOP FOR TRADE

   if(isSpecial && special_Length >= 15)
      sl = MathMax(sl,minLow - PointATR(100));
//   if(touch_1_Long)
//      sl = MathMax(sl,iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(_paramExpert.GetSetParam().SLTouch_1));
//
//   if(touch_2_Long)
//      sl = MathMax(sl,iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(_paramExpert.GetSetParam().SLTouch_2));

   if(continueGreenPosition >= 60)
      sl = MathMax(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLBB1));

   if(sl > Bar(1).Close())
      PositionClose(position);


   return true;
}


bool CTrailingGreen::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   
   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);
   
   int continueGreenPosition = 200;

   if(continueGreen != NULL)
      continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   double maxHigh = INT_MIN;
   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();
   int special_Length = INT_MIN;

   if(isSpecial)
      special_Length = Bars(_Symbol,PERIOD_M15,continueGreen.Start(),continueGreen.Special());

   bool touch_1_Short = false;
   bool touch_2_Short = false;
   for(int i = 1; i <= continueGreenPosition; i++)
   {
      if(Bar(i).Low() < iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(400))
         touch_1_Short = true;
         
      if(Bar(i).Low() < iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(600))
         touch_2_Short = true;
   }


   sl = MathMin(sl,bb_120.Middle(1) - PointATR(_optSL));

   if(sl < Bar(1).Close())
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;

//// TRAILING AND DYNAMIC STOP FOR TRADE

   if(isSpecial && special_Length >= 15)
      sl = MathMin(sl,maxHigh + PointATR(100));
      
//   if(touch_1_Short)
//      sl = MathMin(sl,iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(_paramExpert.GetSetParam().SLTouch_1));
//      
//   if(touch_2_Short)
//      sl = MathMin(sl,iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(_paramExpert.GetSetParam().SLTouch_2));
      
   if(continueGreenPosition >= 60)
      sl = MathMin(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLBB1));

   if(sl < Bar(1).Close())
      PositionClose(position);


   return true;
}


double CTrailingGreen::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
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
