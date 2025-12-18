#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseBBH1.mqh"


class CTrailingBBH1 : public CParentTrailingBB
{
   public: CTrailingBBH1(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingBBH1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CBBH1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CBBH1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CBBH1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CBBH1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CBBH1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CBBH1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CBBH1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CBBH1EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CBBH1DAX_TP1(TP1);
      return;
   }


   if(InpSymbol == GOLD)
   {
      _TP1 = new CBBH1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CBBH1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CBBH1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CBBH1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CBBH1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CBBH1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CBBH1TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CBBH1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CBBH1WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CBBH1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingBBH1::CTrailingBBH1(CConfig* paramExpert) : CParentTrailingBB()
{
   _paramExpert = paramExpert;

   _optTP = paramExpert.GetSetParam().curr_TP;
   _optSL = paramExpert.GetSetParam().curr_SL;
   _optBorder = paramExpert.GetSetParam().SL_Border;

   CreatNewFields();
}


bool CTrailingBBH1::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   if(indexPosition > 450)
      tp = MathMin(tp,bb_120.Upper(1) - PointATR(60));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CRedBull *waveDeal = wave;
   CArrayAquaBull* arrayAquaDeal = arrayAqua;
   CAquaBull* aquaDeal = aqua;

   if(aqua == NULL || !aqua.Into())
      return false;

   bool isNewAqua = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < aquaDeal.Start())
   {
      aquaDeal = arrayAquaDeal.At(arrayAquaDeal.Total() - i);
      i++;
      isNewAqua = true;
      while(aquaDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         arrayAquaDeal = waveDeal.GetArrayAqua();
         i = 1;
         aquaDeal = arrayAquaDeal.At(arrayAquaDeal.Total() - i);
      }
   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

   return false;
}


bool CTrailingBBH1::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   if(indexPosition > 450)
      tp = MathMax(tp,bb_120.Lower(1) + PointATR(60));

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CRedBear *waveDeal = wave;
   CArrayAquaBear* arrayAquaDeal = arrayAqua;
   CAquaBear* aquaDeal = aqua;

   if(aqua == NULL || !aqua.Into())
      return false;

   bool isNewAqua = false;
   bool isNewWave = false;
   int i = 2;
   int j = 2;
   while(position.Time() < aquaDeal.Start())
   {
      aquaDeal = arrayAquaDeal.At(arrayAquaDeal.Total() - i);
      i++;
      isNewAqua = true;
      while(aquaDeal == NULL)
      {
         waveDeal = arrayWave.At(arrayWave.Total() - j);
         j++;
         isNewWave = true;
         arrayAquaDeal = waveDeal.GetArrayAqua();
         i = 1;
         aquaDeal = arrayAquaDeal.At(arrayAquaDeal.Total() - i);
      }
   }

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);


   return false;
}


bool CTrailingBBH1::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBull *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMax(sl,bb_120.Middle(1) - PointATR(0));

   sl = MathMax(sl,bb_120.Lower(1) - PointATR(300));

   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120.Upper(i) - PointATR(50))
         touchBBLong = true;
   }

   if(touchBBLong)
      sl = MathMax(sl,bb_120.Lower(1) - PointATR(0));


   return true;
}


bool CTrailingBBH1::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBear *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMin(sl,bb_120.Middle(1) + PointATR(0));

   sl = MathMin(sl,bb_120.Upper(1) + PointATR(300));

   bool touchBBShort = false;
   for(int i = 1; i < indexPosition; i++)
   {

      if(Bar(i).High() < bb_120.Lower(i) + PointATR(50))
         touchBBShort = true;
   }

   if(touchBBShort)
      sl = MathMin(sl,bb_120.Upper(1) + PointATR(0));


   return true;
}


double CTrailingBBH1::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
      CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else
   {
      return false;
   }

   if(InpSymbol == GBPUSD)
   {
      if (aquaLength < 1)
         return false;

      if (aquaLength > _arrayGBM.Total())
         return false;

      if (aquaLength > _arrayRF.Total())
         return false;

      if (aquaLength > _arrayXGB.Total())
         return false;

      double aversumGbm10 = 0;
      double averSumRf10 = 0;
      double averSumXgb10 = 0;
      int countJ = 0;

      for (int j = MathMax(0,aquaLength - 3); j < aquaLength; j++)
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
