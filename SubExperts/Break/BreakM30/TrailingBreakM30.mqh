#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"

//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"


class CTrailingBreakM30 : public CParentTrailingBB
{
   public: CTrailingBreakM30(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingBreakM30::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CBreakM30GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CBreakM30USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CBreakM30EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CBreakM30EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CBreakM30BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CBreakM30AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CBreakM30ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CBreakM30EURCHF_TP1(TP1);
      return;
   }

   if(InpSymbol == DAX)
   {
      _TP1 = new CBreakM30DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CBreakM30GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CBreakM30NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CBreakM30NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CBreakM30NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CBreakM30SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CBreakM30SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CBreakM30TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CBreakM30USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CBreakM30WTI_TP1(TP1);
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CBreakM30GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingBreakM30::CTrailingBreakM30(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
{
   _paramExpert = paramExpert;

   _optTP = optTP;
   _optSL = optSL;
   _optBorder = optBorder;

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


bool CTrailingBreakM30::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
   CCustomBB* bb_120_M30 = ExtExpert.GetBB_120_M30();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CArraySubWave* arrayPurpleDeal = arrayPurple;
   CAreaWave* purpleDeal = purple;

   if(purple == NULL)
      return false;

   if(!purple.Into())
      return false;

   bool isNewPurple = false;
   int i = 2;
   while(position.Time() < purpleDeal.Start())
   {
      purpleDeal = arrayPurpleDeal.At(arrayPurpleDeal.Total() - i);
      i++;
      isNewPurple = true;
   }

   if(indexPosition > 240)
      tp = MathMin(tp,bb_120_M30.Upper(1) - PointATR(20));

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckLong(position, _optTP);
         if((purple.Length() == InpNumberBarPrint))
      {
         _TP1.WriteValueFilter(purple.Start(),position.Time());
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
      tp = MathMin(tp,bb_120_M30.Upper(1) + PointATR(260));
   }

   return false;
}


bool CTrailingBreakM30::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
   CCustomBB* bb_120_M30 = ExtExpert.GetBB_120_M30();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CArraySubWave* arrayPurpleDeal = arrayPurple;
   CAreaWave* purpleDeal = purple;

   if(purple == NULL)
      return false;

   if(!purple.Into())
      return false;

   bool isNewPurple = false;
   int i = 2;
   while(position.Time() < purpleDeal.Start())
   {
      purpleDeal = arrayPurpleDeal.At(arrayPurpleDeal.Total() - i);
      i++;
      isNewPurple = true;
   }

   if(indexPosition > 240)
      tp = MathMax(tp,bb_120_M30.Lower(1) + PointATR(20));

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckShort(position, _optTP);
      if((purple.Length() == InpNumberBarPrint))
      {
         _TP1.WriteValueFilter(purple.Start(),position.Time());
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

   if (_TP1._modeNEW == _SP)
   {
      tp = MathMax(tp,bb_120_M30.Lower(1) - PointATR(260));
   }

   return false;
}


bool CTrailingBreakM30::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
   CCustomBB *bb_120_M30 = ExtExpert.GetBB_120_M30();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   sl = MathMax(sl,bb_120_M30.Middle(1) - PointATR(30));

   if(indexPosition > 20)
      sl = MathMax(sl,bb_120_M30.Middle(1) - PointATR(20));


   return true;
}


bool CTrailingBreakM30::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
   CCustomBB *bb_120_M30 = ExtExpert.GetBB_120_M30();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   sl = MathMin(sl,bb_120_M30.Middle(1) + PointATR(30));

   if(indexPosition > 20)
      sl = MathMin(sl,bb_120_M30.Middle(1) + PointATR(20));


   return true;
}


double CTrailingBreakM30::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else
   {
      return false;
   }

   if (purpleLength < 1)
      return false;

   double sumGbm = 0;
   double aversumGbm = 0;
   if(purpleLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total(); i++)
      {
         sumGbm += ((CModel*)((CArrayObj*)_arrayGBM.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(purpleLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total(); i++)
      {
         sumRf += ((CModel*)((CArrayObj*)_arrayRF.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(purpleLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total(); i++)
      {
         sumXgb += ((CModel*)((CArrayObj*)_arrayXGB.At(purpleLength - 1)).At(i)).Predict(_TP1);
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total();
      }
   }

   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,purpleLength);
      _arrLongPredRF.Add(averSumRf,purpleLength);
      _arrLongPredXGB.Add(averSumXgb,purpleLength);

      avAvSumGBM = _arrLongPredGBM.GetAverPred(purpleLength);
      avAvSumRF = _arrLongPredRF.GetAverPred(purpleLength);
      avAvSumXGB = _arrLongPredXGB.GetAverPred(purpleLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,purpleLength);
      _arrShortPredRF.Add(averSumRf,purpleLength);
      _arrShortPredXGB.Add(averSumXgb,purpleLength);

      avAvSumGBM = _arrShortPredGBM.GetAverPred(purpleLength);
      avAvSumRF = _arrShortPredRF.GetAverPred(purpleLength);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(purpleLength);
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
