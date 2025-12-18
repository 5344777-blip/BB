#include <Expert\ExpertTrailing.mqh>
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\ParentTrailingBB.mqh"
#include "PosCloseReversalM1.mqh"

//#include "ModelsTP\GBPUSD\ModelsTPGBPUSD.mqh"


class CTrailingReversalM1 : public CParentTrailingBB
{
   public: CTrailingReversalM1(CConfig* paramExpert,double optTP,int optSL,int optBorder);

   private: virtual void CreatNewFields();
   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl);
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp);
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl);

   public: virtual double CheckModels(string direct);
};


void CTrailingReversalM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _TP1 = new CReversalM1GBPUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _TP1 = new CReversalM1USDJPY_TP1(TP1);
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _TP1 = new CReversalM1EURUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _TP1 = new CReversalM1EURGBP_TP1(TP1);
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _TP1 = new CReversalM1BTCUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _TP1 = new CReversalM1AUDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _TP1 = new CReversalM1ETHUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _TP1 = new CReversalM1EURCHF_TP1(TP1);
      return;
   }


   if(InpSymbol == DAX)
   {
      _TP1 = new CReversalM1DAX_TP1(TP1);
      return;
   }

   if(InpSymbol == GOLD)
   {
      _TP1 = new CReversalM1GOLD_TP1(TP1);
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _TP1 = new CReversalM1NIKK225_TP1(TP1);
      return;
   }

   if(InpSymbol == NQ100)
   {
      _TP1 = new CReversalM1NQ100_TP1(TP1);
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _TP1 = new CReversalM1NZDUSD_TP1(TP1);
      return;
   }

   if(InpSymbol == SILVER)
   {
      _TP1 = new CReversalM1SILVER_TP1(TP1);
      return;
   }

   if(InpSymbol == SPX500)
   {
      _TP1 = new CReversalM1SPX500_TP1(TP1);
      return;
   }

   if(InpSymbol == TESLA)
   {
      _TP1 = new CReversalM1TESLA_TP1(TP1);
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _TP1 = new CReversalM1USDCAD_TP1(TP1);
      return;
   }

   if(InpSymbol == WTI)
   {
      _TP1 = new CReversalM1WTI_TP1(TP1);
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _TP1 = new CReversalM1GBPJPY_TP1(TP1);
      return;
   }
}


CTrailingReversalM1::CTrailingReversalM1(CConfig* paramExpert,double optTP,int optSL,int optBorder) : CParentTrailingBB()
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


bool CTrailingReversalM1::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM1;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   CAreaWave* lastOrangeDeal = lastOrange;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMin(tp,bb_120M1.Upper(1) - PointATR(20));
   }

   if(lastOrange == NULL)
      return false;

   bool isNewLastOrange = false;
   int i = 2;
   while(position.Time() < lastOrangeDeal.Start())
   {
      lastOrangeDeal = arrayOrange.At(arrayOrange.Total() - i);
      i++;
      isNewLastOrange = true;
   }

   int lastOrangePosition = iBarShift(_Symbol,PERIOD_M1,lastOrangeDeal.Start());

   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckLong(position, _optTP);
      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
      {
         _TP1.WriteValueFilterTP(position,lastOrangeDeal.Length());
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
      double tpBase = bb_120M1.Middle(1) + bb_120M1.Delta(1) * _paramExpert.GetSetParam().TP_filters;

      if(tpBase < iOpen(_Symbol,PERIOD_CURRENT,0))
      {
         PositionClose(position);
         return true;
      }

      if(lastOrangePosition > _paramExpert.GetSetParam().barsMA)
      {
         if(iOpen(_Symbol,PERIOD_CURRENT,0) > bb_120M1.Middle(1) + bb_120M1.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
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


bool CTrailingReversalM1::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM1;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   CAreaWave* lastOrangeDeal = lastOrange;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   if(indexPosition > _paramExpert.GetSetParam().TPBB)
   {
      tp = MathMax(tp,bb_120M1.Lower(1) + PointATR(20));
   }

   if(lastOrange == NULL)
      return false;

   bool isNewLastOrange = false;
   int i = 2;
   while(position.Time() < lastOrangeDeal.Start())
   {
      lastOrangeDeal = arrayOrange.At(arrayOrange.Total() - i);
      i++;
      isNewLastOrange = true;
   }

   int lastOrangePosition = iBarShift(_Symbol,PERIOD_M1,lastOrangeDeal.Start());
      
   if(_TP1._modeNEW == _PRINT)
   {
      _TP1.CheckShort(position, _optTP);
      if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _TP)
      {
         _TP1.WriteValueFilterTP(position,lastOrangeDeal.Length());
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
      double tpBase = bb_120M1.Middle(1) - bb_120M1.Delta(1) * _paramExpert.GetSetParam().TP_filters;

      if(tpBase > iOpen(_Symbol,PERIOD_CURRENT,0))
      {
         PositionClose(position);
         return true;
      }

      if(lastOrangePosition > _paramExpert.GetSetParam().barsMA)
      {
         if(iOpen(_Symbol,PERIOD_CURRENT,0) < bb_120M1.Middle(1) - bb_120M1.Delta(1) * (_paramExpert.GetSetParam().TP_filters - 0.24))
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


bool CTrailingReversalM1::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   double price = position.PriceCurrent();
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();

   CParentTrailingBB::CheckTrailingStopLongSl(position,sl);

   sl = MathMax(sl,bb_120M1.Lower(1) - PointATR(_paramExpert.GetSetParam().SL_filters));

   return true;
}


bool CTrailingReversalM1::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   double price = position.PriceCurrent();

   CParentTrailingBB::CheckTrailingStopShortSl(position,sl);

   sl = MathMin(sl,bb_120M1.Upper(1) + PointATR(_paramExpert.GetSetParam().SL_filters));

   return true;
}



double CTrailingReversalM1::CheckModels(string direct)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM1;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM1;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else
   {
      return false;
   }

   if(InpSymbol == GBPUSD)
   {
      if (orangeLength < 1)
         return false;

      if (orangeLength > _arrayGBM.Total())
         return false;

      if (orangeLength > _arrayRF.Total())
         return false;

      if (orangeLength > _arrayXGB.Total())
         return false;

      double aversumGbm10 = 0;
      double averSumRf10 = 0;
      double averSumXgb10 = 0;
      int countJ = 0;

      for (int j = MathMax(0,orangeLength - 3); j < orangeLength; j++)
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
