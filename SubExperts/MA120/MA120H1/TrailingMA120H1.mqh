#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"


class CTrailingMA120H1 : public CParentTrailingBB
{
   public: CTrailingMA120H1(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingMA120H1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CMA120H1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CMA120H1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CMA120H1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CMA120H1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CMA120H1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CMA120H1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CMA120H1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CMA120H1EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CMA120H1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CMA120H1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CMA120H1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CMA120H1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CMA120H1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CMA120H1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CMA120H1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CMA120H1WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CMA120H1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingMA120H1::CTrailingMA120H1(CConfig* paramExpert) : CParentTrailingBB()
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


bool CTrailingMA120H1::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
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
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(70));

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

//   if (_TP1._mode == _SP)
//   {
//
//   }
//
//   if(_TP1._mode == _PRINT)
//   {
//      if(blueDeal.Length() == InpNumberBarPrint)
//      {
//         _TP1.WriteValueFilter(blueDeal.Start(),position.Time());
//      }
//   }


   return false;
}


bool CTrailingMA120H1::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{  
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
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
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(70));

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);

//   if (_TP1._mode == _SP)
//   {
//
//   }
//
//   if(_TP1._mode == _PRINT)
//   {
//      if(blueDeal.Length() == InpNumberBarPrint)
//      {
//         _TP1.WriteValueFilter(blueDeal.Start(),position.Time());
//      }
//   }

   return false;
}


bool CTrailingMA120H1::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBull *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);


   sl = MathMax(sl,bb_120.MA(1) - PointATR(_paramExpert.GetSetParam().SL_trade));

   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120.Upper(i) - PointATR(50))
         touchBBLong = true;
   }

   bool touchBBLong120 = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120M15.Upper(i) - PointATR(30))
         touchBBLong120 = true;
   }
   
//   if(touchBBLong)
//      sl = MathMax(sl,bb_120.Middle(1) - PointATR(0));
//
   if(touchBBLong120)
      sl = MathMax(sl,bb_120.MA(1) - PointATR(120));


   return true;
}


bool CTrailingMA120H1::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();
   double price = position.PriceCurrent();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBear *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   sl = MathMin(sl,bb_120.MA(1) + PointATR(_paramExpert.GetSetParam().SL_trade));

   bool touchBBShort = false;
   for(int i = 1; i < indexPosition; i++)
   {

      if(Bar(i).Low() < bb_120.Lower(i) + PointATR(50))
         touchBBShort = true;
   }
   bool touchBBShort120 = false;
   for(int i = 1; i < indexPosition; i++)
   {

      if(Bar(i).Low() < bb_120M15.Lower(i) + PointATR(20))
         touchBBShort120 = true;
   }

//   if(touchBBShort)
//      sl = MathMin(sl,bb_120.Middle(1) + PointATR(0));
//
   if(touchBBShort120)
      sl = MathMin(sl,bb_120.MA(1) + PointATR(120));


   return true;
}


double CTrailingMA120H1::CheckModels(string direct)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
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
