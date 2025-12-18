#include <Expert/Expert.mqh>

#include "..\Helpers\ArrayBar.mqh"
#include  "..\Helpers\HelperArgument.mqh"

#include "..\SubExpert.mqh"

#include "..\Wraps\CustomBB.mqh"
#include "..\Wraps\CustomMA.mqh"
#include "..\Wraps\BarInfo.mqh"

#include "..\Core\GreenDay\ArrayGreenDayBear.mqh"
#include "..\Core\GreenDay\ArrayGreenDayBull.mqh"

#include "..\Core\Wave\Red\ArrayRedBear.mqh"
#include "..\Core\Wave\Red\ArrayRedBull.mqh"

#include "..\Core\Wave\Orange\ArrayOrangeBear.mqh"
#include "..\Core\Wave\Orange\ArrayOrangeBull.mqh"

#include "..\Core\Wave\Purple\ArrayPurpleBear.mqh"
#include "..\Core\Wave\Purple\ArrayPurpleBull.mqh"

int InpFast = 1;
int InpSlow = 10;
int InpSupSlow = 50;
int Inp5Period = 5;

class CExpertAdvanced : public CExpert
{
   public: CArrayObj _arraySubExpert;

   protected: virtual bool CheckTrailingOrderLong();
   protected: virtual bool CheckTrailingOrderShort();
   protected: virtual bool UpdateOrder(double price,double sl,double tp,datetime ex);

   public: CExpertAdvanced();
   public: ~CExpertAdvanced();
   public: virtual void OnTick(void);

   public: virtual bool InitIndicators(CIndicators *indicators = NULL);

   //BB
   protected: CCustomBB* m_BB;
   public: CCustomBB* GetBB_120_M15(){return GetPointer(m_BB);};
   protected: CCustomBB* m_BB_480_M15;
   public: CCustomBB* GetBB_480_M15(){return GetPointer(m_BB_480_M15);};

   private: CCustomBB* _BB_120_M1;
   public: CCustomBB* GetBB_120_M1(){return GetPointer(_BB_120_M1);};
   private: CCustomBB* _BB_360_M1;
   public: CCustomBB* GetBB_360_M1(){return GetPointer(_BB_360_M1);};
   private: CCustomBB* _BB_120_M5;
   public: CCustomBB* GetBB_120_M5(){return GetPointer(_BB_120_M5);};
   private: CCustomBB* _BB_360_M5;
   public: CCustomBB* GetBB_360_M5(){return GetPointer(_BB_360_M5);};
   private: CCustomBB* m_BB_1440_M5;
   public: CCustomBB* GetBB_1440_M5(){return GetPointer(m_BB_1440_M5);};
   private: CCustomBB* _BB_120_M30;
   public: CCustomBB* GetBB_120_M30(){return GetPointer(_BB_120_M30);};
   private: CCustomBB* _BB_480_M30;
   public: CCustomBB* GetBB_480_M30(){return GetPointer(_BB_480_M30);};
   private: CCustomBB* m_BB_120_H1;
   public: CCustomBB* GetBB_120_H1(){return GetPointer(m_BB_120_H1);};
   private: CCustomBB* _BB_120_H4;
   public: CCustomBB* GetBB_120_H4(){return GetPointer(_BB_120_H4);};
   private: CCustomBB* _BB_100_D1;
   public: CCustomBB* GetBB_100_D1(){return GetPointer(_BB_100_D1);};


   private: CCustomBB* _BB_120_M5_3;
   public: CCustomBB* GetBB_120_M5_3(){return GetPointer(_BB_120_M5_3);};
   private: CCustomBB* _BB_120_M5_4;
   public: CCustomBB* Get_BB_120_M5_4(){return GetPointer(_BB_120_M5_4);};

   //MA
   protected: CCustomMA *m_MA_240_15;
   public: CCustomMA* GetMA_240_M15(){return GetPointer(m_MA_240_15);};
   protected: CCustomMA *m_MA_480_M15;
   public: CCustomMA* GetMA_480_M15(){return GetPointer(m_MA_480_M15);};
   protected: CCustomMA *m_MA_960_15;
   public: CCustomMA* GetMA_960_M15(){return GetPointer(m_MA_960_15);};

   private: CCustomMA *m_MA_240_M1;
   public: CCustomMA* GetMA_240_M1(){return GetPointer(m_MA_240_M1);};
   private: CCustomMA *m_MA_120_M5;
   public: CCustomMA* GetMA_120_M5(){return GetPointer(m_MA_120_M5);};
   private: CCustomMA *m_MA_240_M5;
   public: CCustomMA* GetMA_240_M5(){return GetPointer(m_MA_240_M5);};
   private: CCustomMA *m_MA_240_M30;
   public: CCustomMA* GetMA_240_M30(){return GetPointer(m_MA_240_M30);};

   public: CiCustom _ATR;// Индикатор ATR
   public: CiCustom _ATR_Price;// Индикатор ATR_Price

   public: CArrayGreenDayBear *arrayGreenDayBear;
   public: CArrayGreenDayBull *arrayGreenDayBull;
   public: CArrayRedBear *arrayWaveBear;
   public: CArrayRedBull *arrayWaveBull;

   public: CArrayGreenDayBear *arrayGreenDayBearH1;
   public: CArrayGreenDayBull *arrayGreenDayBullH1;
   public: CArrayRedBear *arrayWaveBearH1;
   public: CArrayRedBull *arrayWaveBullH1;

   protected: bool CreateBB(CIndicators *indicators);
   protected: bool CreateMA_240(CIndicators *indicators);
   public: bool CreateATR(CIndicators *indicators);
   public: bool CreateATR_P(CIndicators *indicators);
   public: bool InitTrend();
   private: bool isInit;

   private: CBar* bars[1001];
   public: CBar* GetBars(int i){return GetPointer(bars[i]);};

   public: CArrayGreenDayBear *arrayGreenDayBearM1;
   public: CArrayGreenDayBull *arrayGreenDayBullM1;
   public: CArrayRedBear *arrayWaveBearM1;
   public: CArrayRedBull *arrayWaveBullM1;

   public: CArrayGreenDayBear *arrayGreenDayBearM5;
   public: CArrayGreenDayBull *arrayGreenDayBullM5;
   public: CArrayRedBear *arrayWaveBearM5;
   public: CArrayRedBull *arrayWaveBullM5;

   public: CArrayGreenDayBear *arrayGreenDayBearM30;
   public: CArrayGreenDayBull *arrayGreenDayBullM30;
   public: CArrayRedBear *arrayWaveBearM30;
   public: CArrayRedBull *arrayWaveBullM30;

   public: CArrayBar* _arrayBar_M15;
   public: CArrayBar* _arrayBar_M1;
   public: CArrayBar* _arrayBar_M5;
   public: CArrayBar* _arrayBar_M30;

   public: CArrayOrangeBull *arrayOrangeBull;
   public: CArrayOrangeBear *arrayOrangeBear;
   public: CArrayOrangeBull *arrayOrangeBullM5;
   public: CArrayOrangeBear *arrayOrangeBearM5;

   public: CArrayOrangeBull *arrayOrangeBullM30;
   public: CArrayOrangeBear *arrayOrangeBearM30;
   public: CArrayOrangeBull *arrayOrangeBullM1;
   public: CArrayOrangeBear *arrayOrangeBearM1;

   public: CArraySubWave* _arrayPurpleBull;
   public: CArraySubWave* _arrayPurpleBear;
   public: CArraySubWave* _arrayPurpleBullM5;
   public: CArraySubWave* _arrayPurpleBearM5;

   public: CArraySubWave* _arrayPurpleBullM30;
   public: CArraySubWave* _arrayPurpleBearM30;
   public: CArraySubWave* _arrayPurpleBullM1;
   public: CArraySubWave* _arrayPurpleBearM1;

   private: int _limitCheck;

   public: ulong GetMagic(){return this.m_magic;};

   protected: virtual bool CheckOpen();
   public: virtual bool CheckOpenLong();
   public: virtual bool CheckOpenShort();

   public: virtual bool CheckTrailingStop();
   public: virtual bool CheckTrailingStopLong();
   public: virtual bool CheckTrailingStopShort();

   virtual bool OpenLong(double price,double sl,double tp);
   virtual bool OpenShort(double price,double sl,double tp);
   virtual double LotOpenLong(double price,double sl);
   virtual double LotOpenShort(double price,double sl);

   public: bool Processing(void);

   public: CSubExpert *AtArrSubExp(const int index) const;

   public: bool CheckTrailingStopLong(CPositionInfo* position,double& sl,double& tp);
   public: bool CheckTrailingStopShort(CPositionInfo* position,double& sl,double& tp);

   public: bool CheckPosition();
   public: void SetDirection();
   public: bool CheckSignal();
   private: bool CheckRevers();
   private: virtual bool CheckReverseLong();
   private: virtual bool CheckReverseShort();
   //public: CBarInfo* _barInfo;

   public: virtual void SetTrend(){};
   protected: virtual void PreCalculateTrend();

   protected: int _countNumberNormal;
   protected: int GetCountNumberNormal(){return _countNumberNormal;};

   public: CArrCurrency _arrCurrNotHand;
   public: CArrCurrency _arrCurrHand;

   //public: void ParseHistory();
   //private: bool _isParsedHistory;

   public: virtual void Deinit();
};


//void CExpertAdvanced::ParseHistory()
//{
//   if(!_isParsedHistory)
//   {
//      CDealInfo myDeals;
//      long totDeals = 0;
//      long dealMagic = 0;
//      ulong dealTicket = 0;
//      double dealProfit = 0;
//      long dealType = -1;
//      string dealSymbol = "";
//      datetime timeFinish = 0;
//      if(InpTimeFinish != 0)
//      {
//         timeFinish = InpTimeFinish;
//      }
//      else
//      {
//         timeFinish = TimeCurrent();
//      }
//
//      if (HistorySelect(InpTimeStart,timeFinish))
//      {
//         totDeals = HistoryDealsTotal();
//      }
//
//      //Parse
//      for (int i = 0; i < totDeals; i++)
//      {
//         dealTicket = HistoryDealGetTicket(i);
//         myDeals.Ticket(dealTicket);
//         if (dealTicket > 0)
//         {
//            dealMagic = (int)myDeals.Magic();
//            dealProfit = HistoryDealGetDouble(dealTicket,DEAL_PROFIT);
//            dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
//            dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);
//         }
//
//         if(dealType == DEAL_TYPE_BUY || dealType == DEAL_TYPE_SELL)
//         {
//            bool isAnyCheckTrue = false;
//            for(int j = 0; j < _arraySubExpert.Total(); j++)
//            {
//               if(AtArrSubExp(j).CheckDeal(dealMagic,dealSymbol,dealProfit))
//                  isAnyCheckTrue = true;
//            }
//            if(isAnyCheckTrue)
//            {
//               _arrCurrNotHand.AddDeal(dealSymbol,dealProfit);
//            }
//            else
//            {
//               _arrCurrHand.AddDeal(dealSymbol,dealProfit);
//            }
//         }
//      }
//
//      //Print
//      string fileNameUnique = TmpFileName("resultParseDeal","csv");
//      int file_handle = FileOpen(directoryName + "//" + fileNameUnique,FILE_READ|FILE_WRITE|FILE_CSV);
//      if(file_handle != INVALID_HANDLE)
//      {
//         string result = "";
//         for(int j = 0; j < _arraySubExpert.Total(); j++)
//         {
//            result += AtArrSubExp(j).ExpertResultToString();
//         }
//
//         string resultNotHand = _arrCurrNotHand.ResultToString();
//         result += "\n" + "SummNotHand" + resultNotHand;
//
//         string resultHand = _arrCurrHand.ResultToString();
//         result += "\n" + "SummHand" + resultHand;
//
//         FileWrite(file_handle,result);
//         FileClose(file_handle);
//      }
//
//      _isParsedHistory = true;
//   }
//}


CSubExpert *CExpertAdvanced::AtArrSubExp(const int index) const
{
   return _arraySubExpert.At(index);
}


bool CExpertAdvanced::CheckTrailingStopLong(CPositionInfo *position,double &sl,double &tp)
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).ExpertType() == position.Magic())
      {
         return AtArrSubExp(i).CheckTrailingStopLong(position,sl,tp);
      }
   }

   return false;
}


bool CExpertAdvanced::CheckTrailingStopShort(CPositionInfo *position,double &sl,double &tp)
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).ExpertType() == position.Magic())
      {
         return AtArrSubExp(i).CheckTrailingStopShort(position,sl,tp);
      }
   }

   return false;
}


bool CExpertAdvanced::CheckPosition()
{
   bool res = false;
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).SelectPosition())
      {
         res = true;
         break;
      }
   }

   return res;
}


void CExpertAdvanced::SetDirection()
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
      AtArrSubExp(i).SetDirection();
}


CExpertAdvanced::CExpertAdvanced()
{
   isInit = (false);

   m_BB = new CCustomBB(_Symbol, PERIOD_M15);
   m_BB_480_M15 = new CCustomBB(_Symbol, PERIOD_M15);
   _BB_120_H4 = new CCustomBB(_Symbol, PERIOD_M15);
   _BB_120_M1 = new CCustomBB(_Symbol, PERIOD_M1);
   _BB_360_M1 = new CCustomBB(_Symbol, PERIOD_M1);
   _BB_120_M5 = new CCustomBB(_Symbol, PERIOD_M5);
   _BB_360_M5 = new CCustomBB(_Symbol, PERIOD_M5);
   m_BB_1440_M5 = new CCustomBB(_Symbol, PERIOD_M5);
   _BB_120_M30 = new CCustomBB(_Symbol, PERIOD_M30);
   _BB_480_M30 = new CCustomBB(_Symbol, PERIOD_M30);
   m_BB_120_H1 = new CCustomBB(_Symbol, PERIOD_H1);
   _BB_100_D1 = new CCustomBB(_Symbol, PERIOD_D1);


   _BB_120_M5_3 = new CCustomBB(_Symbol, PERIOD_M5);
   _BB_120_M5_4 = new CCustomBB(_Symbol, PERIOD_M5);

   m_MA_240_15 = new CCustomMA(_Symbol,PERIOD_M15);
   m_MA_960_15 = new CCustomMA(_Symbol,PERIOD_M15);
   m_MA_480_M15 = new CCustomMA(_Symbol,PERIOD_M15);
   m_MA_240_M1 = new CCustomMA(_Symbol,PERIOD_M1);
   m_MA_120_M5 = new CCustomMA(_Symbol,PERIOD_M5);
   m_MA_240_M5 = new CCustomMA(_Symbol,PERIOD_M5);
   m_MA_240_M30 = new CCustomMA(_Symbol,PERIOD_M30);

   //_barInfo = new CBarInfo(_Symbol,PERIOD_M15);

   _limitCheck = 0;
   _countNumberNormal = 2;

   //_isParsedHistory = false;
}


CExpertAdvanced::~CExpertAdvanced()
{
   delete _arrayBar_M15;
   delete _arrayBar_M1;
   delete _arrayBar_M5;
   delete _arrayBar_M30;

   delete arrayGreenDayBull;
   delete arrayGreenDayBear;
   delete arrayWaveBear;
   delete arrayWaveBull;
   delete arrayOrangeBear;
   delete arrayOrangeBull;
   delete _arrayPurpleBear;
   delete _arrayPurpleBull;

   delete arrayGreenDayBullH1;
   delete arrayGreenDayBearH1;
   delete arrayWaveBearH1;
   delete arrayWaveBullH1;
   
   delete arrayGreenDayBullM5;
   delete arrayGreenDayBearM5;
   delete arrayWaveBullM5;
   delete arrayWaveBearM5;
   delete arrayOrangeBullM5;
   delete arrayOrangeBearM5;
   delete _arrayPurpleBearM5;
   delete _arrayPurpleBullM5;

   delete arrayGreenDayBullM30;
   delete arrayGreenDayBearM30;
   delete arrayWaveBullM30;
   delete arrayWaveBearM30;
   delete arrayOrangeBullM30;
   delete arrayOrangeBearM30;
   delete _arrayPurpleBearM30;
   delete _arrayPurpleBullM30;

   delete arrayGreenDayBullM1;
   delete arrayGreenDayBearM1;
   delete arrayWaveBullM1;
   delete arrayWaveBearM1;
   delete arrayOrangeBullM1;
   delete arrayOrangeBearM1;
   delete _arrayPurpleBearM1;
   delete _arrayPurpleBullM1;

   delete m_BB;
   delete m_BB_480_M15;
   delete m_BB_120_H1;
   delete _BB_120_H4;
   delete _BB_100_D1;
   delete _BB_120_M30;
   delete _BB_480_M30;
   delete _BB_120_M1;
   delete _BB_360_M1;
   delete _BB_120_M5;
   delete _BB_360_M5;
   delete m_BB_1440_M5;
   delete m_MA_240_15;
   delete m_MA_960_15;
   delete m_MA_120_M5;
   delete m_MA_240_M5;
   delete m_MA_240_M1;
   delete m_MA_240_M30;
   delete m_MA_480_M15;
   //delete _barInfo;
}


bool CExpertAdvanced::CheckTrailingOrderLong(void)
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).ExpertType() == m_order.Magic() && AtArrSubExp(i).SignalLong())
      {
         Magic(AtArrSubExp(i).ExpertType());

         double price,sl,tp;
         datetime ex;
         if(AtArrSubExp(i).CheckUpdateOrderLong(GetPointer(m_order),price,sl,tp,ex))
            return (UpdateOrder(price,sl,tp,ex));
      }
   }

   return false;
}


bool CExpertAdvanced::CheckTrailingOrderShort(void)
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).ExpertType() == m_order.Magic() && AtArrSubExp(i).SignalShort())
      {
         Magic(AtArrSubExp(i).ExpertType());

         double price,sl,tp;
         datetime ex;
         if(AtArrSubExp(i).CheckUpdateOrderShort(GetPointer(m_order),price,sl,tp,ex))
            return (UpdateOrder(price,sl,tp,ex));
      }
   }

   return false;
}


bool CExpertAdvanced::UpdateOrder(double price,double sl,double tp,datetime ex)
{
   ulong  ticket=m_order.Ticket();
   if(price==EMPTY_VALUE)
      return(m_trade.OrderDelete(ticket));

   return(m_trade.OrderModify(ticket,price,sl,tp,m_order.TypeTime(),ex));
}

void CExpertAdvanced::OnTick(void)
{
   //--- check process flag
   if(!m_on_tick_process)
      return;
//--- updated quotes and indicators
   if(!Refresh())
      return;

   if(!isInit)
   {
      isInit = true;

      ExtArrInd.Init();

      this.SetTrend();
      PreCalculateTrend();

      for(int i = 0; i < _arraySubExpert.Total(); i++)
         if(AtArrSubExp(i).ExpertType() == InpExpertTypeSignal)
            AtArrSubExp(i).AddColumnNamesFrames();
   }

   _arrayBar_M15.Calculate();
   _arrayBar_M30.Calculate();
   _arrayBar_M1.Calculate();
   _arrayBar_M5.Calculate();
   if(_arrayBar_M15.GetBars(1).Time() == iTime(_Symbol,PERIOD_M15,1))
   {
      arrayGreenDayBear.Refresh();
      arrayGreenDayBull.Refresh();
      arrayWaveBear.Calculation();
      arrayWaveBull.Calculation();
      arrayGreenDayBearH1.Refresh();
      arrayGreenDayBullH1.Refresh();
      arrayWaveBearH1.Calculation();
      arrayWaveBullH1.Calculation();
   }

   arrayGreenDayBearM5.Refresh();
   arrayGreenDayBullM5.Refresh();
   arrayWaveBearM5.Calculation();
   arrayWaveBullM5.Calculation();

   arrayGreenDayBearM1.Refresh();
   arrayGreenDayBullM1.Refresh();
   arrayWaveBearM1.Calculation();
   arrayWaveBullM1.Calculation();

   arrayGreenDayBearM30.Refresh();
   arrayGreenDayBullM30.Refresh();
   arrayWaveBearM30.Calculation();
   arrayWaveBullM30.Calculation();

   arrayOrangeBull.Calculation();
   arrayOrangeBear.Calculation();

   arrayOrangeBullM5.Calculation();
   arrayOrangeBearM5.Calculation();

   arrayOrangeBullM1.Calculation();
   arrayOrangeBearM1.Calculation();
   arrayOrangeBullM30.Calculation();
   arrayOrangeBearM30.Calculation();

   _arrayPurpleBear.Calculation();
   _arrayPurpleBull.Calculation();

   _arrayPurpleBearM5.Calculation();
   _arrayPurpleBullM5.Calculation();

   _arrayPurpleBearM1.Calculation();
   _arrayPurpleBullM1.Calculation();
   _arrayPurpleBearM30.Calculation();
   _arrayPurpleBullM30.Calculation();

//   if(_limitCheck < 1)
//   {
//      _limitCheck++;
//      double price = SymbolInfoDouble(_Symbol,SYMBOL_ASK) - 2000 * _Point;
//      m_trade.SetOrderExpiration(TimeCurrent() + 60 * 15);
//      m_trade.Buy(0.01,price,price - 500 * _Point,price + 100 * _Point);
//
//   }

   Processing();
}


bool CExpertAdvanced::CheckOpenLong()
{
   double price = EMPTY_VALUE;
   double sl = 0.0;
   double tp = 0.0;
   datetime expiration = TimeCurrent();
   bool result = false;

   for(int  i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).CheckOpenLong(price,sl,tp,expiration))
      {
         Magic(AtArrSubExp(i).ExpertType());
         if(!m_trade.SetOrderExpiration(expiration))
            m_expiration = expiration;

         if(OpenLong(price,sl,tp))
         {
            string print = AtArrSubExp(i).ShortcutExpertType() + ": ";
            string patterns = "expertType" + " " + TimeToString(iTime(_Symbol,_Period,0)) + " " + string(_Period);
            DrawNumber(0,_Period,clrWhite,100,print,patterns);

            result = true;
         }
      }
   }

   return result;
}


bool CExpertAdvanced::CheckOpenShort()
{
   double price = EMPTY_VALUE;
   double sl = 0.0;
   double tp = 0.0;
   datetime expiration = TimeCurrent();
   bool result = false;

   for(int  i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).CheckOpenShort(price,sl,tp,expiration))
      {
         Magic(AtArrSubExp(i).ExpertType());
         if(!m_trade.SetOrderExpiration(expiration))
            m_expiration = expiration;

         if(OpenShort(price,sl,tp))
         {
            string print = AtArrSubExp(i).ShortcutExpertType() + ": ";
            string patterns = "expertType + weight" + " " + TimeToString(iTime(_Symbol,_Period,0)) + " " + string(_Period);
            DrawNumber(0,_Period,clrWhite,100,print,patterns);

            result = true;
         }
      }
   }

   return result;
}


bool CExpertAdvanced::CheckSignal()
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).SignalShort() || AtArrSubExp(i).SignalLong())
         return true;
   }

   return false;
}

bool CExpertAdvanced::Processing(void)
{
   bool res = false;
   SetDirection();

   //if(!CheckPosition() && !CheckSignal() && OrdersTotal() == 0)
   //   return res;

   if(CheckPosition())
   {
      if(CheckTrailingStop())
         res = true;

      if(CheckRevers())
         res =true;
   }

   int total=OrdersTotal();
   if(total!=0)
   {
      for(int i=total-1; i>=0; i--)
      {
         m_order.SelectByIndex(i);

         if(CheckTrailingOrderLong())
            res = true;

         if(CheckTrailingOrderShort())
            res = true;
      }
   }

   if(CheckOpen())
      res = true;
   

   double profitLong = 0;
   double profitShort = 0;

   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).SelectPosition())
      {
         if(m_position.PositionType() == POSITION_TYPE_BUY)
            profitLong += iClose(_Symbol,PERIOD_CURRENT,0) - m_position.PriceOpen();
         else
            profitShort += m_position.PriceOpen() - iClose(_Symbol,PERIOD_CURRENT,0);
      }
   }

   double maxProfit = PointATR(3700);

   if(profitLong > maxProfit)
   {
      for(int i = 0; i < _arraySubExpert.Total(); i++)
      {
         if(AtArrSubExp(i).SelectPosition())
         {
            Magic(AtArrSubExp(i).ExpertType());
            if(m_position.PositionType() == POSITION_TYPE_BUY)
            {
               m_trade.PositionClose(m_position.Ticket());
               res = true;
            }
         }
      }
   }

   if(profitShort > maxProfit)
   {
      for(int i = 0; i < _arraySubExpert.Total(); i++)
      {
         if(AtArrSubExp(i).SelectPosition())
         {
            Magic(AtArrSubExp(i).ExpertType());
            if(m_position.PositionType() == POSITION_TYPE_SELL)
            {
               m_trade.PositionClose(m_position.Ticket());
               res = true;
            }
         }
      }
   }

   bool checkConditionTPLong = false;
   for(int i = 0; i < _arraySubExpert.Total(); i++)
      if(AtArrSubExp(i).CheckConditionTPLong())
         checkConditionTPLong = true;

   if(checkConditionTPLong)
   {
      for(int i = 0; i < _arraySubExpert.Total(); i++)
      {
         if(AtArrSubExp(i).SelectPosition())
         {
            Magic(AtArrSubExp(i).ExpertType());
            if(m_position.PositionType() == POSITION_TYPE_BUY)
            {
               m_trade.PositionClose(m_position.Ticket());
               res = true;
            }
         }
      }
   }

   bool checkConditionTPShort = false;
   for(int i = 0; i < _arraySubExpert.Total(); i++)
      if(AtArrSubExp(i).CheckConditionTPShort())
         checkConditionTPShort = true;

   if(checkConditionTPShort)
   {
      for(int i = 0; i < _arraySubExpert.Total(); i++)
      {
         if(AtArrSubExp(i).SelectPosition())
         {
            Magic(AtArrSubExp(i).ExpertType());
            if(m_position.PositionType() == POSITION_TYPE_SELL)
            {
               m_trade.PositionClose(m_position.Ticket());
               res = true;
            }
         }
      }
   }


   for(int i = 0; i < _arraySubExpert.Total(); i++)
      AtArrSubExp(i).AddFrames();

   return res;
}


bool CExpertAdvanced::CheckTrailingStop()
{
   bool result = false;
   

   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).SelectPosition())
      {
         Magic(AtArrSubExp(i).ExpertType());
         if(m_position.PositionType() == POSITION_TYPE_BUY)
         {
            if(CheckTrailingStopLong())
               result = true;
         }
         else
         {
            if(CheckTrailingStopShort())
               result = true;
         }
      }
   }
   return result;
}


bool CExpertAdvanced::CheckRevers()
{
   bool result = false;

   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).SelectPosition())
      {
         Magic(AtArrSubExp(i).ExpertType());
         if(m_position.PositionType() == POSITION_TYPE_BUY)
         {
            if(CheckReverseLong())
               result = true;
         }
         else
         {
            if(CheckReverseShort())
               result = true;
         }
      }
   }

   return result;
}


bool CExpertAdvanced::CheckReverseLong()
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).CheckReversLong((int)m_position.Magic()))
      {
         m_trade.PositionClose(m_position.Ticket());
         return true;
      }
   }
   return false;
}


bool CExpertAdvanced::CheckReverseShort()
{
   for(int i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(AtArrSubExp(i).CheckReversShort((int)m_position.Magic()))
      {
         m_trade.PositionClose(m_position.Ticket());
         return true;
      }
   }
   return false;
}


bool CExpertAdvanced::CheckTrailingStopLong(void)
{
   double sl = EMPTY_VALUE;
   double tp = EMPTY_VALUE;

   if(CheckTrailingStopLong(GetPointer(m_position),sl,tp))
   {
      double position_sl = m_position.StopLoss();
      double position_tp = m_position.TakeProfit();

      if(sl==EMPTY_VALUE)
         sl = position_sl;
      else
         sl = m_symbol.NormalizePrice(sl);
      if(tp == EMPTY_VALUE)
         tp = position_tp;
      else
         tp = m_symbol.NormalizePrice(tp);
      if(sl == position_sl && tp == position_tp)
         return false;

      return(TrailingStopLong(sl,tp));
   }

   return false;
}


bool CExpertAdvanced::CheckTrailingStopShort(void)
{
   double sl = EMPTY_VALUE;
   double tp = EMPTY_VALUE;

   if(CheckTrailingStopShort(GetPointer(m_position),sl,tp))
   {
      double position_sl = m_position.StopLoss();
      double position_tp = m_position.TakeProfit();

      if(sl==EMPTY_VALUE)
         sl = position_sl;
      else
         sl = m_symbol.NormalizePrice(sl);
      if(tp == EMPTY_VALUE)
         tp = position_tp;
      else
         tp = m_symbol.NormalizePrice(tp);
      if(sl == position_sl && tp == position_tp)
         return false;

      return(TrailingStopShort(sl,tp));
   }

   return false;
}


bool CExpertAdvanced::InitIndicators(CIndicators *indicators)
{
   indicators = GetPointer(m_indicators);

   if(!CExpert::InitIndicators(indicators)) return(false);
   if(!CreateATR(indicators)) return(false);
   if(!CreateATR_P(indicators)) return(false);
   if(!CreateBB(indicators)) return(false);

   if(!m_MA_240_15.Create(indicators,240,clrRed)) return false;
   if(!m_MA_120_M5.Create(indicators,120,clrBlue)) return false;
   if(!m_MA_240_M5.Create(indicators,240,clrRed)) return false;
   if(!m_MA_240_M30.Create(indicators,240,clrRed)) return false;
      //TesterHideIndicators(true);
   if(!m_MA_480_M15.Create(indicators,480,clrRed)) return false;
   if(!m_MA_960_15.Create(indicators,960,clrYellow)) return false;
      //TesterHideIndicators(false);
   //if(!_barInfo.Create()) return false;

   
   _arrayBar_M15 = new CArrayBar(_Symbol,PERIOD_M15);
   _arrayBar_M1 = new CArrayBar(_Symbol,PERIOD_M1);
   _arrayBar_M5 = new CArrayBar(_Symbol,PERIOD_M5);
   _arrayBar_M30 = new CArrayBar(_Symbol,PERIOD_M30);


   return(true);
}

bool CExpertAdvanced::CreateBB(CIndicators *indicators)
{
   TesterHideIndicators(false);
   m_BB.Create(120, 120, 0, 2.0,
               clrAliceBlue, clrAqua, 2,
               6,
               GetPointer(_ATR_Price),
               1, 5, 10, 50);

   _BB_120_M5.Create(120, 120, 0, 2,
                     clrBlue, clrBlue, 2,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);



   m_BB_480_M15.Create(480, 480, 0, 2,
                       clrAquamarine, clrAquamarine, 3,
                       6,
                       GetPointer(_ATR_Price),
                       1, 5, 10, 50);

   TesterHideIndicators(true);
   
   m_BB_120_H1.Create(120, 120, 0, 2,
                      clrYellow, clrYellow, 3,
                      6,
                      GetPointer(_ATR_Price),
                      1, 5, 10, 50);

   _BB_120_H4.Create(1920, 1920, 0, 2,
                     clrYellow, clrYellow, 1,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);

   _BB_120_M30.Create(120, 120, 0, 2,
                      clrYellow, clrYellow, 3,
                      6,
                      GetPointer(_ATR_Price),
                      1, 5, 10, 50);

   _BB_480_M30.Create(480, 480, 0, 2,
                      clrYellow, clrYellow, 1,
                      6,
                      GetPointer(_ATR_Price),
                      1, 5, 10, 50);

   _BB_100_D1.Create(100, 100, 0, 2,
                     clrYellow, clrYellow, 1,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);

   _BB_120_M1.Create(120, 120, 0, 2,
                     clrBlue, clrBlue, 1,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);

   _BB_360_M1.Create(360, 360, 0, 2,
                     clrBlue, clrBlue, 1,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);

   _BB_360_M5.Create(360, 360, 0, 2,
                     clrBlue, clrBlue, 2,
                     6,
                     GetPointer(_ATR_Price),
                     1, 5, 10, 50);

   m_BB_1440_M5.Create(1440, 1440, 0, 2,
                       clrBlue, clrBlue, 2,
                       6,
                       GetPointer(_ATR_Price),
                       1, 5, 10, 50);

   _BB_120_M5_3.Create(120, 120, 0, 4,
                       clrBlue, clrBlue, 2,
                       6,
                       GetPointer(_ATR_Price),
                       1, 5, 10, 50);

   return(true);
}

bool CExpertAdvanced::InitTrend(void)
{
   return true;
}

bool CExpertAdvanced::CreateATR(CIndicators *indicators)
{
   if(indicators==NULL) return(false);

   if(!indicators.Add(GetPointer(_ATR)))
   {
      printf(__FUNCTION__+": ошибка добавления объекта ATR_new");
      return(false);
   }

   MqlParam parameter[5];
   parameter[0].type = TYPE_STRING;
   parameter[0].string_value = "::Indicator\\ATR_new.ex5";
   parameter[1].type=TYPE_INT;
   parameter[1].integer_value = InpFast;
   parameter[2].type = TYPE_INT;
   parameter[2].integer_value = Inp5Period;
   parameter[3].type = TYPE_INT;
   parameter[3].integer_value = InpSlow;
   parameter[4].type = TYPE_INT;
   parameter[4].integer_value = InpSupSlow;

   if(!_ATR.Create(m_symbol.Name(),PERIOD_D1,IND_CUSTOM,5,parameter))
   {
      printf(__FUNCTION__+": ошибка инициализации объекта ATR_new");
      return(false);
   }

   if(!_ATR.NumBuffers(4)) return(false);


   return(true);
}

bool CExpertAdvanced::CreateATR_P(CIndicators *indicators)
{
   if(indicators==NULL) return(false);

   if(!indicators.Add(GetPointer(_ATR_Price)))
   {
      printf(__FUNCTION__+": ошибка добавления объекта ATR_Price");
      return(false);
   }

   MqlParam parameter[5];
   parameter[0].type = TYPE_STRING;
   parameter[0].string_value = "::Indicator\\ATR_Price.ex5";
   parameter[1].type=TYPE_INT;
   parameter[1].integer_value = InpFast;
   parameter[2].type = TYPE_INT;
   parameter[2].integer_value = Inp5Period;
   parameter[3].type = TYPE_INT;
   parameter[3].integer_value = InpSlow;
   parameter[4].type = TYPE_INT;
   parameter[4].integer_value = InpSupSlow;

   if(!_ATR_Price.Create(m_symbol.Name(),PERIOD_D1,IND_CUSTOM,5,parameter))
   {
      printf(__FUNCTION__+": ошибка инициализации объекта ATR_Price");
      return(false);
   }

   if(!_ATR_Price.NumBuffers(4)) return(false);

   return(true);
}


bool CExpertAdvanced::OpenLong(double price,double sl,double tp)
{
   if(price == EMPTY_VALUE)
      return false;

   double lot = LotOpenLong(price,sl);

   lot = LotCheck(lot,price,ORDER_TYPE_BUY);
   if(lot == 0.0)
      return false;

   return(m_trade.Buy(lot,price,sl,tp));
}


bool CExpertAdvanced::OpenShort(double price,double sl,double tp)
{
   if(price == EMPTY_VALUE)
      return false;

   double lot = LotOpenShort(price,sl);

   lot = LotCheck(lot,price,ORDER_TYPE_BUY);
   if(lot == 0.0)
      return false;

   return(m_trade.Sell(lot,price,sl,tp));
}


double CExpertAdvanced::LotOpenLong(double price,double sl)
{
   for(int  i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(CompareMagic(AtArrSubExp(i).ExpertType()))
      {
         return NormalizeDouble(AtArrSubExp(i).CheckLotOpenLong(price,sl), GetCountNumberNormal());
      }
   }
   return 0;
}


double CExpertAdvanced::LotOpenShort(double price,double sl)
{
   for(int  i = 0; i < _arraySubExpert.Total(); i++)
   {
      if(CompareMagic(AtArrSubExp(i).ExpertType()))
      {
         return NormalizeDouble(AtArrSubExp(i).CheckLotOpenShort(price,sl), GetCountNumberNormal());
      }
   }
   return 0;
}


bool CExpertAdvanced::CheckOpen()
{
   bool result = false;
//   uint countPositionLong = 0;
//   uint countPositionShort = 0;
//   double profitLong = 0;
//   double profitShort = 0;
//
//   for(int i = 0; i < _arraySubExpert.Total(); i++)
//   {
//      if(AtArrSubExp(i).SelectPosition())
//      {
//         if(m_position.PositionType() == POSITION_TYPE_BUY)
//         {
//            countPositionLong++;
//            profitLong += iClose(_Symbol,PERIOD_CURRENT,0) - m_position.PriceOpen();
//         }
//         else
//         {
//            countPositionShort++;
//            profitShort += m_position.PriceOpen() - iClose(_Symbol,PERIOD_CURRENT,0);
//         }
//      }
//   }
//
//   double maxProfit = PointATR(3700);
//   if(countPositionLong <= 4)
//   {
//      if(profitLong < maxProfit)
         if(CheckOpenLong())
            result = true;
//   }
//
//   if(countPositionShort <= 4)
//   {
//      if(profitShort < maxProfit)
         if(CheckOpenShort())
            result = true;
//   }
//

   return result;
}


void CExpertAdvanced::PreCalculateTrend()
{
   arrayWaveBull.SetArrayWaveBack(arrayWaveBear);
   arrayWaveBear.SetArrayWaveBack(arrayWaveBull);

   arrayWaveBearH1.SetArrayWaveBack(arrayWaveBullH1);
   arrayWaveBullH1.SetArrayWaveBack(arrayWaveBearH1);

   arrayWaveBullM5.SetArrayWaveBack(arrayWaveBearM5);
   arrayWaveBearM5.SetArrayWaveBack(arrayWaveBullM5);

   arrayWaveBullM1.SetArrayWaveBack(arrayWaveBearM1);
   arrayWaveBearM1.SetArrayWaveBack(arrayWaveBullM1);

   arrayWaveBullM30.SetArrayWaveBack(arrayWaveBearM30);
   arrayWaveBearM30.SetArrayWaveBack(arrayWaveBullM30);

   for (int i = 4 * 24 * 20; i >= 1; i--)
   {
      arrayGreenDayBear.Refresh(i);
      arrayGreenDayBull.Refresh(i);
      arrayWaveBear.Calculation(i);
      arrayWaveBull.Calculation(i);
      arrayOrangeBear.Calculation(i);
      arrayOrangeBull.Calculation(i);
      arrayOrangeBearM5.Calculation(i);
      arrayOrangeBullM5.Calculation(i);
      arrayOrangeBearM30.Calculation(i);
      arrayOrangeBullM30.Calculation(i);
      arrayOrangeBearM1.Calculation(i);
      arrayOrangeBullM1.Calculation(i);

      arrayGreenDayBearH1.Refresh(i);
      arrayGreenDayBullH1.Refresh(i);
      arrayWaveBearH1.Calculation(i);
      arrayWaveBullH1.Calculation(i);

      arrayGreenDayBearM5.Refresh(i);
      arrayGreenDayBullM5.Refresh(i);
      arrayWaveBearM5.Calculation(i);
      arrayWaveBullM5.Calculation(i);

      arrayGreenDayBearM1.Refresh(i);
      arrayGreenDayBullM1.Refresh(i);
      arrayWaveBearM1.Calculation(i);
      arrayWaveBullM1.Calculation(i);

      arrayGreenDayBearM30.Refresh(i);
      arrayGreenDayBullM30.Refresh(i);
      arrayWaveBearM30.Calculation(i);
      arrayWaveBullM30.Calculation(i);

      _arrayPurpleBear.Calculation(i);
      _arrayPurpleBull.Calculation(i);
      _arrayPurpleBearM5.Calculation(i);
      _arrayPurpleBullM5.Calculation(i);

      _arrayPurpleBearM30.Calculation(i);
      _arrayPurpleBullM30.Calculation(i);
      _arrayPurpleBearM1.Calculation(i);
      _arrayPurpleBullM1.Calculation(i);
   }
}


void CExpertAdvanced::Deinit()
{
   CExpert::Deinit();
}
