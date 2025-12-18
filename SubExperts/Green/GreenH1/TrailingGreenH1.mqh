#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"


class CTrailingGreenH1 : public CParentTrailingBB
{
   public: CTrailingGreenH1(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingGreenH1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CGreenH1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CGreenH1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CGreenH1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CGreenH1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CGreenH1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CGreenH1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CGreenH1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CGreenH1EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CGreenH1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CGreenH1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CGreenH1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CGreenH1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CGreenH1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CGreenH1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CGreenH1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CGreenH1WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CGreenH1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingGreenH1::CTrailingGreenH1(CConfig* paramExpert) : CParentTrailingBB()
{
   _paramExpert = paramExpert;

   _optTP = paramExpert.GetSetParam().curr_TP;
   _optSL = paramExpert.GetSetParam().curr_SL;
   _optBorder = paramExpert.GetSetParam().SL_Border;

   CreatNewFields();

   if(InpSymbol == GBPUSD)
   {

   }
}


bool CTrailingGreenH1::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBull *waveDeal = wave;
   CGreenDayBullAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   double openPrice = position.PriceOpen();

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   tp = MathMin(tp,iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(_paramExpert.GetSetParam().curr_TP));
   
   //if(_TP1._mode == _SP)
   //      return true;

   if(indexPosition > _paramExpert.GetSetParam().TakeClose)
      tp = bb_120_M15.Upper(1) - PointATR(30);

   if(indexPosition >= 1.2 * _paramExpert.GetSetParam().TakeClose)
      PositionClose(position);

   if(tp < Bar(1).Close())
      PositionClose(position);


   return false;
}


bool CTrailingGreenH1::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{  
   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CRedBear *waveDeal = wave;
   CGreenDayBearAdvanced *greenDeal = green;
   CArea *continueGreenDeal = continueGreen;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);
   double openPrice = position.PriceOpen();

   int continueGreenPosition = iBarShift(_Symbol,PERIOD_M15,continueGreen.Start());

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   tp = MathMax(tp,iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(_paramExpert.GetSetParam().curr_TP));
      
   //if(_TP1._mode == _SP)
   //      return true;

   if(indexPosition >= _paramExpert.GetSetParam().TakeClose)
      tp = bb_120_M15.Lower(1) + PointATR(30);

   if(continueGreenPosition >= 1.2 *_paramExpert.GetSetParam().TakeClose)
      PositionClose(position);

   if(tp > Bar(1).Close())
      PositionClose(position);


   return false;
}


bool CTrailingGreenH1::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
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
      if(Bar(i).High() > iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(1000))
         touch_1_Long = true;
         
      if(Bar(i).High() > iLow(_Symbol,PERIOD_M15,continueGreen.IndexLow()) + PointATR(1500))
         touch_2_Long = true;
   }

   sl = MathMax(sl,bb_120.Middle(1) + PointATR(_optSL));

   if(sl > Bar(1).Close())
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;

   if(isSpecial && special_Length >= 40)
      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch_1));

   if(continueGreenPosition >= 100)
      sl = MathMax(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLBB1));

   if(sl > Bar(1).Close())
      PositionClose(position);


   return true;
}


bool CTrailingGreenH1::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
   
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
      if(Bar(i).Low() < iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(800))
         touch_1_Short = true;
         
      if(Bar(i).Low() < iHigh(_Symbol,PERIOD_M15,continueGreen.IndexHigh()) - PointATR(1200))
         touch_2_Short = true;
   }


   sl = MathMin(sl,bb_120.Middle(1) - PointATR(_optSL));

   if(sl < Bar(1).Close())
      PositionClose(position);

   if(_TP1._mode == _SP)
      return true;

   if(isSpecial && special_Length >= 40)
      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch_1));
      
   if(continueGreenPosition >= 100)
      sl = MathMin(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLBB1));

   if(sl < Bar(1).Close())
      PositionClose(position);


   return true;
}


double CTrailingGreenH1::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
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
