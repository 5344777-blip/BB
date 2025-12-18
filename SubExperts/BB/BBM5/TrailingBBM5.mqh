#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseBBM5.mqh"
//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"


class CTrailingBBM5 : public CParentTrailingBB
{
   public: CTrailingBBM5(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingBBM5::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CBBM5GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CBBM5USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CBBM5EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CBBM5EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CBBM5BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CBBM5AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CBBM5ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CBBM5EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CBBM5DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CBBM5GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CBBM5NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CBBM5NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CBBM5NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CBBM5SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CBBM5SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CBBM5TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CBBM5USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CBBM5WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CBBM5GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingBBM5::CTrailingBBM5(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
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


bool CTrailingBBM5::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CRedBull *waveDeal = wave;
   CArrayAquaBull* arrayAquaDeal = arrayAqua;
   CAquaBull* aquaDeal = aqua;

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_360M5 = ExtExpert.GetBB_360_M5();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
      tp = MathMin(tp,bb_120.Upper(1) - PointATR(20));

//   if(indexPosition >= 90 && BB_120H1.CountBarsOverMA(indexPosition,1) <= 0)
//      tp = MathMin(tp,BB_120H1.Middle(1) - PointATR(20));
//
//   if(indexPosition >= 100 && BB_360M5.CountBarsUnderUpper(indexPosition,1) <= 0)
//      tp = MathMin(tp,BB_360M5.Upper(1) - PointATR(30));
//
//   if(indexPosition >= 85 && BB_120H1.CountBarsUnderUpper(indexPosition,1) <= 0)
//      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(30));
//
//   if(arrayAqua.Total() >= 3)
//      tp = MathMin(tp,bb_120.Lower(indexPosition) + PointATR(1000));
//
//   if(wave.NewZIndex() >= 3)
//      tp = MathMin(tp,bb_120.Lower(indexPosition) + PointATR(800));
//
//   if(BB_120H1.Upper(indexPosition) - bb_120.Lower(indexPosition) > PointATR(800))
//      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(30));
//
//   if(countStopedGreenDay >= 3)
//   {
//      PositionClose(position);
//      return true;
//   }
//
//   if(countStopedGreenDay >= 2 && Bar_M5(1).Close() - bb_120.Lower(indexPosition) >= PointATR(1200))
//   {
//      PositionClose(position);
//      return true;
//   }

   if(aqua == NULL)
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

   int aquaPosition = iBarShift(_Symbol,PERIOD_M5,aquaDeal.Start());

//   if(aquaPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsOverMA(indexPosition,1) <= 3)
//   {
//      if(bb_120.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMin(tp,bb_120.Middle(1) - PointATR(20));
//   }

//   if((aquaDeal.Length() == InpNumberBarPrint))
//   {
//      _TP1.CheckLong(position, _optTP);
//      if(_TP1._mode == _PRINT)
//      {
//         _TP1.WriteValueFilter(aquaDeal.Start(),position.Time());
//      }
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
//
   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);
//
//   if (_TP1._mode == _SP)
//   {
//      double tpBase = bb_120.Middle(1) + bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//
//      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return false;
//      }
//
//      if(aquaPosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(bb_120.Middle(1) + bb_120.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.23) < iOpen(_Symbol,PERIOD_CURRENT,0))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//
//      tp = MathMin(tp,tpBase);
//   }


   return false;
}


bool CTrailingBBM5::CheckTrailingStopShortTp(CPositionInfo* position,double& tp)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CRedBear *waveDeal = wave;
   CArrayAquaBear* arrayAquaDeal = arrayAqua;
   CAquaBear* aquaDeal = aqua;

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_360M5 = ExtExpert.GetBB_360_M5();
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   
   if(indexPosition > _paramExpert.GetSetParam().TPBB)
      tp = MathMax(tp,bb_120.Lower(1) + PointATR(20));

//   if(indexPosition >= 90 && BB_120H1.CountBarsUnderMA(indexPosition,1) <= 0)
//      tp = MathMax(tp,BB_120H1.Middle(1) + PointATR(20));
//
//   if(indexPosition >= 100 && BB_360M5.CountBarsUnderLower(indexPosition,1) <= 0)
//      tp = MathMax(tp,BB_360M5.Lower(1) + PointATR(30));
//
//   if(indexPosition >= 85 && BB_120H1.CountBarsUnderLower(indexPosition,1) <= 0)
//      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(30));
//
//   if(arrayAqua.Total() >= 3)
//      tp = MathMax(tp,bb_120.Upper(indexPosition) - PointATR(1000));
//
//   if(wave.NewZIndex() >= 3)
//      tp = MathMax(tp,bb_120.Upper(indexPosition) - PointATR(800));
//
//   if(bb_120.Upper(indexPosition) - BB_120H1.Lower(indexPosition) > PointATR(800))
//      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(30));
//
//   if(countStopedGreenDay >= 3)
//   {
//      PositionClose(position);
//      return true;
//   }
//
//   if(countStopedGreenDay >= 2 && bb_120.Upper(indexPosition) - Bar_M5(1).Close() >= PointATR(1200))
//   {
//      PositionClose(position);
//      return true;
//   }

   if(aqua == NULL)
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
   int aquaPosition = iBarShift(_Symbol,PERIOD_M5,aquaDeal.Start());

//   if(aquaPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 3)
//   {
//      if(bb_120.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMax(tp,bb_120.Middle(1) + PointATR(20));
//   }

//   if((aquaDeal.Length() == InpNumberBarPrint))
//   {
//      _TP1.CheckShort(position, _optTP);
//      if(_TP1._mode == _PRINT)
//      {
//         _TP1.WriteValueFilter(aquaDeal.Start(),position.Time());
//      }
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
//
   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);
//
//   if (_TP1._mode == _SP)
//   {
//      double tpBase = bb_120.Middle(1) - bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;
//      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return false;
//      }
//
//      if(aquaPosition > _paramExpert.GetSetParam().barsMA)
//      {
//         if(iOpen(_Symbol,PERIOD_CURRENT,0) < bb_120.Middle(1) - bb_120.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.23))
//         {
//            PositionClose(position);
//            return true;
//         }
//      }
//
//
//      tp = MathMax(tp,tpBase);
//
//   }


   return false;
}


bool CTrailingBBM5::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBull *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   int aquaPosition = 200;

   if(aqua != NULL)
      aquaPosition = iBarShift(_Symbol,PERIOD_M5,aqua.Start());

   bool touchBBLong = false;
   bool touch34Long = false;
   double minLow = INT_MAX;

   for(int i = 1; i <= MathMax(1,aquaPosition -1); i++)
   {
      if(Bar_M5(i).High() > bb_120.Upper(i) - PointATR(20))
         touchBBLong = true;

      if(Bar_M5(i).High() > bb_120.Middle(1) + bb_120.Delta(1) * 0.24)
         touch34Long = true;
      
      if(Bar_M5(i).Low() < minLow)
         minLow = Bar_M5(i).Low();
   }

   sl = MathMax(sl,bb_120.Lower(1) - PointATR(_optSL));

   if(touch34Long)
      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBLong)
      sl = MathMax(sl,bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && aquaPosition > 30)
         sl = MathMax(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(sl > Bar_M5(1).Close())
      PositionClose(position);


   return true;
}


bool CTrailingBBM5::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBear *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   int aquaPosition = 200;

   if(aqua != NULL)
      aquaPosition = iBarShift(_Symbol,PERIOD_M5,aqua.Start());

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;

   for(int i = 1; i <= MathMax(1,aquaPosition -1); i++)
   {
      if(Bar_M5(i).Low() < bb_120.Lower(i) + PointATR(20))
         touchBBShort = true;

      if(Bar_M5(i).Low() < bb_120.Middle(1) - bb_120.Delta(1) * 0.24)
         touch34Short = true;
      
      if(Bar_M5(i).High() > maxHigh)
         maxHigh = Bar_M5(i).High();
   }

   sl = MathMin(sl,bb_120.Upper(1) + PointATR(_optSL));

   if(touch34Short)
      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBShort)
      sl = MathMin(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && aquaPosition > 30)
         sl = MathMin(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(sl < Bar_M5(1).Close())
      PositionClose(position);


   return true;
}


double CTrailingBBM5::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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


   if(InpSymbol == TESLA)
   {

   }

   return false;
}
