#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"

//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"

class CTrailingMA240 : public CParentTrailingBB
{
   public: CTrailingMA240(CConfig* paramExpert);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingMA240::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CMA240GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CMA240USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CMA240EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CMA240EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CMA240BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CMA240AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CMA240ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CMA240EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CMA240DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CMA240GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CMA240NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CMA240NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CMA240NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CMA240SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CMA240SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CMA240TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CMA240USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CMA240WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CMA240GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingMA240::CTrailingMA240(CConfig* paramExpert) : CParentTrailingBB()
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


bool CTrailingMA240::CheckTrailingStopLongTp(CPositionInfo* position,double& tp)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   CRedBull *waveDeal = wave;
   CArrayMABull* arrayGoldDeal = arrayGold;
   CMABull* goldDeal = gold;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120.Upper(1) - PointATR(30));
   }

   if(indexPosition >= 40 && BB_120H1.CountBarsOverMA(indexPosition,1) <= 0)
      tp = MathMin(tp,BB_120H1.Middle(1) - PointATR(20));

   if(BB_120H1.Upper(indexPosition) - MA_240.MA(indexPosition) > PointATR(1200))
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(30));

   if(indexPosition >= 120 && BB_120H1.CountBarsOverUpper(indexPosition,1) <= 0)
      tp = MathMin(tp,BB_120H1.Upper(1) - PointATR(30));
      
   if(arrayGold.Total() >= 3)
      tp = MathMin(tp,MA_240.MA(indexPosition) + PointATR(1000));

   if(wave.NewZIndex() >= 3)
      tp = MathMin(tp,MA_240.MA(indexPosition) + PointATR(1100));

   if(countStopedGreenDay >= 2)
   {
      PositionClose(position);
      return true;
   }

   if(gold == NULL)
      return false;

//   bool isNewGold = false;
//   bool isNewWave = false;
//   int i = 2;
//   int j = 2;
//   while(position.Time() < goldDeal.Start())
//   {
//      goldDeal = arrayGoldDeal.At(arrayGoldDeal.Total() - i);
//      i++;
//      isNewGold = true;
//      while(goldDeal == NULL)
//      {
//         waveDeal = arrayWave.At(arrayWave.Total() - j);
//         j++;
//         isNewWave = true;
//         arrayGoldDeal = waveDeal.GetArrayGold();
//         i = 1;
//         goldDeal = arrayGoldDeal.At(arrayGoldDeal.Total() - i);
//      }
//   }
//
//   int goldPosition = iBarShift(_Symbol,PERIOD_M15,goldDeal.Start());
//
//   if(goldPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsOverMA(indexPosition,1) <= 2)
//   {
//      if(bb_120.Middle(1) < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMin(tp,bb_120.Middle(1) - PointATR(20));
//   }
//
//
//   if(_TP1._mode == _PRINT)
//   {
//      _TP1.CheckLong(position, _optTP);
//      if((gold.Length() == InpNumberBarPrint))
//      {
//         _TP1.WriteValueFilter(gold.Start(),position.Time());
//      }
//   }
//
//   if(_TP1._mode == _SAGTP)
//   {
//      //тут получаем новое TP
//      double tpSAGON = _TP1.GetTPForLongForSagon(position, _optTP);
//      if(tpSAGON > -1)
//      {
//         tp = tpSAGON;
//      }
//      return true;
//   }

   CParentTrailingBB::CheckTrailingStopLongTp(position,tp);

//   if (_TP1._mode == _SP)
//   {
//      double tpBase = MA_240.MA(1) + bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;;
//
//      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMin(tp,tpBase);
//   }


      
      
   return false;
}


bool CTrailingMA240::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   CRedBear *waveDeal = wave;
   CArrayMABear* arrayGoldDeal = arrayGold;
   CMABear* goldDeal = gold;
   
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();

   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120.Lower(1) + PointATR(30));
   }

   if(indexPosition >= 40 && BB_120H1.CountBarsUnderMA(indexPosition,1) <= 0)
      tp = MathMax(tp,BB_120H1.Middle(1) + PointATR(20));

   if(MA_240.MA(indexPosition) - BB_120H1.Lower(indexPosition) > PointATR(1200))
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(30));

   if(indexPosition >= 120 && BB_120H1.CountBarsUnderLower(indexPosition,1) <= 0)
      tp = MathMax(tp,BB_120H1.Lower(1) + PointATR(30));

   if(arrayGold.Total() >= 3)
      tp = MathMax(tp,MA_240.MA(indexPosition) - PointATR(1000));

   if(wave.NewZIndex() >= 3)
      tp = MathMax(tp,MA_240.MA(indexPosition) - PointATR(1100));

   if(countStopedGreenDay >= 2)
   {
      PositionClose(position);
      return true;
   }

   if(gold == NULL)
      return false;

//   bool isNewGold = false;
//   bool isNewWave = false;
//   int i = 2;
//   int j = 2;
//   while(position.Time() < goldDeal.Start())
//   {
//      goldDeal = arrayGoldDeal.At(arrayGoldDeal.Total() - i);
//      i++;
//      isNewGold = true;
//      while(goldDeal == NULL)
//      {
//         waveDeal = arrayWave.At(arrayWave.Total() - j);
//         j++;
//         isNewWave = true;
//         arrayGoldDeal = waveDeal.GetArrayGold();
//         i = 1;
//         goldDeal = arrayGoldDeal.At(arrayGoldDeal.Total() - i);
//      }
//   }
//   int goldPosition = iBarShift(_Symbol,PERIOD_M15,goldDeal.Start());
//
//   if(goldPosition > _paramExpert.GetSetParam().barsMA && bb_120.CountBarsUnderMA(indexPosition,1) <= 2)
//   {
//      if(bb_120.Middle(1) > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMax(tp,bb_120.Middle(1) + PointATR(20));
//   }
//
//   if(_TP1._mode == _PRINT)
//   {
//      _TP1.CheckShort(position, _optTP);
//      if((gold.Length() == InpNumberBarPrint))
//      {
//         _TP1.WriteValueFilter(gold.Start(),position.Time());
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

   CParentTrailingBB::CheckTrailingStopShortTp(position,tp);

//   if (_TP1._mode == _SP)
//   {
//      double tpBase = MA_240.MA(1) - bb_120.Delta(1) * _paramExpert.GetSetParam().TP_filters;;
//
//      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
//      {
//         PositionClose(position);
//         return true;
//      }
//
//      tp = MathMax(tp,tpBase);
//   }


   return false;
}


bool CTrailingMA240::CheckTrailingStopLongSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);
   CGreenDayBull *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   int goldPosition = 200;
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double price = position.PriceCurrent();

   if(gold != NULL)
      goldPosition = iBarShift(_Symbol,PERIOD_M15,gold.Start());

   bool touchBBLong = false;
   bool touch34Long = false;
   double minLow = INT_MAX;

   for(int i = 1; i <= goldPosition; i++)
   {
      if(Bar(i).High() > bb_120.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar(i).High() > bb_120.Middle(1) + bb_120.Delta(1) * 0.24)
         touch34Long = true;
      
      if(Bar(i).Low() < minLow)
         minLow = Bar(i).Low();
   }

   sl = MathMax(sl,MA_240.MA(1) - PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Long)
      sl = MathMax(sl,minLow - PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBLong)
      sl = MathMax(sl,MA_240.MA(1) - PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMax(sl,bb_120.Middle(1) - PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._mode == _PRINT)
   {
      //need add sl
      //sl = ;
   }


   return true;
}


bool CTrailingMA240::CheckTrailingStopShortSl(CPositionInfo* position,double& sl)
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);
   CGreenDayBear *lastGreen = wave.GetGreenDay(wave.TotalGreenDays() - 1);

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   int goldPosition = 200;
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double price = position.PriceCurrent();

   if(gold != NULL)
      goldPosition = iBarShift(_Symbol,PERIOD_M15,gold.Start());

   bool touchBBShort = false;
   bool touch34Short = false;
   double maxHigh = INT_MIN;

   for(int i = 1; i <= goldPosition; i++)
   {
      if(Bar(i).Low() < bb_120.Lower(i) + PointATR(30))
         touchBBShort = true;

      if(Bar(i).Low() < bb_120.Middle(1) - bb_120.Delta(1) * 0.24)
         touch34Short = true;
      
      if(Bar(i).High() > maxHigh)
         maxHigh = Bar(i).High();
   }

   sl = MathMin(sl,MA_240.MA(1) + PointATR(_paramExpert.GetSetParam().SL_filters));

   if(touch34Short)
      sl = MathMin(sl,maxHigh + PointATR(_paramExpert.GetSetParam().SLTouch34));

   if(touchBBShort)
      sl = MathMin(sl,MA_240.MA(1) + PointATR(_paramExpert.GetSetParam().SLTouchBB));

   if(lastGreen != NULL)
      if(lastGreen.GetDtStart() >= position.Time() && indexPosition > 30)
         sl = MathMin(sl,bb_120.Middle(1) + PointATR(_paramExpert.GetSetParam().SLGreen));

   if(_TP1._mode == _PRINT)
   {
      //need add sl
      //sl = ;
   }


   return true;
}


double CTrailingMA240::CheckModels(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);
      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayGold = wave.GetArrayGold();
      CMABear *gold = arrayGold.At(arrayGold.Total() - 1);
      goldLength = gold.Length();
   }
   else
   {
      return false;
   }

   if (goldLength < 1)
      return false;

   double sumGbm = 0;
   double aversumGbm = 0;
   if(goldLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total(); i++)
      {
         sumGbm += ((CModel*)((CArrayObj*)_arrayGBM.At(goldLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(goldLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total(); i++)
      {
         sumRf += ((CModel*)((CArrayObj*)_arrayRF.At(goldLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(goldLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total(); i++)
      {
         sumXgb += ((CModel*)((CArrayObj*)_arrayXGB.At(goldLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total();
      }
   }

   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,goldLength);
      _arrLongPredRF.Add(averSumRf,goldLength);
      _arrLongPredXGB.Add(averSumXgb,goldLength);

      avAvSumGBM = _arrLongPredGBM.GetAverPred(goldLength);
      avAvSumRF = _arrLongPredRF.GetAverPred(goldLength);
      avAvSumXGB = _arrLongPredXGB.GetAverPred(goldLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,goldLength);
      _arrShortPredRF.Add(averSumRf,goldLength);
      _arrShortPredXGB.Add(averSumXgb,goldLength);

      avAvSumGBM = _arrShortPredGBM.GetAverPred(goldLength);
      avAvSumRF = _arrShortPredRF.GetAverPred(goldLength);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(goldLength);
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

   if(InpSymbol == DAX)
   {

   }

   if(InpSymbol == DAX)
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