#include <Expert\ExpertSignal.mqh>
#include <Expert\ExpertTrailing.mqh>
#include "Signal\Price.mqh"
#include "Filter\ArrFilter.mqh"
#include "Signal\PositionClose.mqh"
#include "Signal\Signal.mqh"
#include "Money\ParentMoneyLotBB.mqh"
#include "Signal/ParentTrailingBB.mqh"

#include "Helpers\ArrCurrency.mqh"

enum EXPERT_DEAl_TYPE
{
   ALL,
   LONG,
   SHORT
};

input EXPERT_DEAl_TYPE InpLongShort;


class CSubExpert : public CObject
{
   public: CSubExpert(){};
   public: CSignal* _signal;
   public: CParentTrailingBB* _trailing;
   public: CPrice* _price;
   public: CParentMoneyLotBB* _money;
   public: CPositionClose* _posClose;
   private: virtual int LongCondition();
   private: virtual int ShortCondition();
   public: bool CheckTrailingStopLong(CPositionInfo* position,double& sl,double& tp);
   public: bool CheckTrailingStopShort(CPositionInfo* position,double& sl,double& tp);
   public: void PositionClose(CPositionInfo* position);
   public: double CheckLotOpenLong(double price,double sl);
   public: double CheckLotOpenShort(double price,double sl);

   public: virtual double Prices(){return _price.Prices();};
   protected:  int _expertType;
   public: virtual int ExpertType(){return _expertType;};

   public: virtual string ShortcutExpertType(){return IntegerToString(_expertType);};

   public: bool SelectPosition();
   public: void SetDirection();

   protected: bool _signalLong;
   public: bool SignalLong(){return _signalLong;};
   protected: bool _signalShort;
   public: bool SignalShort(){return _signalShort;};

   public: virtual bool CheckOpenLong(double &price,double &sl,double &tp,datetime &expiration);
   public: virtual bool CheckUpdateOrderLong(COrderInfo *order_ptr, double &open, double &sl, double &tp, datetime &ex);
   public: virtual bool CheckOpenShort(double &price,double &sl,double &tp,datetime &expiration);
   public: virtual bool CheckUpdateOrderShort(COrderInfo *order_ptr, double &open, double &sl, double &tp, datetime &ex);

   public: bool IsHaveOrderLong();
   public: bool IsHaveOrderShort();

   public: virtual bool CheckReversLong(int magic){return false;};
   public: virtual bool CheckReversShort(int magic){return false;};

   public: virtual bool CheckAreaLong(){return true;};
   public: virtual bool CheckAreaShort(){return true;};
   public: virtual bool CheckBanLong(){return false;};
   public: virtual bool CheckBanShort(){return false;};

   protected: ulong GetDealClosedTPLong();
   protected: ulong GetDealClosedTPShort();
   public: virtual bool CheckConditionTPLong(){return false;};
   public: virtual bool CheckConditionTPShort(){return false;};

   protected: bool CheckTimeCand();
   protected: ENUM_TIMEFRAMES _timeFrame;

   public: CArrCurrency _arrCurr;
   public: bool CheckDeal(long magicDeal,string dealSymbol,double resDeal);
   public: string ExpertResultToString();

   protected: CConfig _paramExpert;

   public: void AddFrames();
   public: void AddColumnNamesFrames();
};


void CSubExpert::SetDirection()
{
   _signalLong = false;
   _signalShort = false;

   if(LongCondition() > 0)
      _signalLong = true;

   if(ShortCondition() > 0)
      _signalShort = true;
}


int CSubExpert::LongCondition()
{
   if(!CheckTimeCand())
      return 0;

   if(InpLongShort == LONG || InpLongShort == ALL)
   {
      if(_expertType == InpExpertTypeSignal || InpExpertTypeSignal == EXPERT_ALL)
      {
         return _signal.LongCondition();
      }
   }

   return 0;
}


bool CSubExpert::CheckTrailingStopLong(CPositionInfo *position,double &sl,double &tp)
{
   if(!CheckTimeCand())
      return false;

   bool result = _trailing.CheckTrailingStopLong(position,sl,tp);

   if(_posClose.CheckPositionCloseLong(position,tp))
   {
      PositionClose(position);
      result = true;
   }

   return result;

}


int CSubExpert::ShortCondition()
{
   if(!CheckTimeCand())
      return 0;

   if(InpLongShort == SHORT || InpLongShort == ALL)
   {
      if(_expertType == InpExpertTypeSignal || InpExpertTypeSignal == EXPERT_ALL)
      {
         return _signal.ShortCondition();
      }
   }

   return 0;
}


bool CSubExpert::CheckTrailingStopShort(CPositionInfo *position,double &sl,double &tp)
{
   if(!CheckTimeCand())
      return false;

   bool result = _trailing.CheckTrailingStopShort(position,sl,tp);

   if(_posClose.CheckPositionCloseShort(position,tp))
   {
      PositionClose(position);
      result = true;
   }

   return result;
}



double CSubExpert::CheckLotOpenLong(double price,double sl)
{
   if(FixedOpenLot)
      return _money.GetFixLot();
   else
      return _money.GetFixLot() * _money.CheckOpenLong(price,sl);
}


double CSubExpert::CheckLotOpenShort(double price,double sl)
{
   if(FixedOpenLot)
      return _money.GetFixLot();
   else
      return _money.GetFixLot() * _money.CheckOpenShort(price,sl);
}


bool CSubExpert::SelectPosition()
{
   bool res = false;
   uint total = PositionsTotal();

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(_expertType == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
      {
         res = true;
         break;
      }
   }

   return(res);
}


bool CSubExpert::CheckOpenLong(double &price,double &sl,double &tp,datetime &expiration)
{
   if(!_signalLong)
      return false;

   bool isHaveOrder = IsHaveOrderLong();
   bool selectPosition = SelectPosition();
   bool checkArea = CheckAreaLong();
   bool checkBan = CheckBanLong();

   if(_signalLong && !isHaveOrder && checkArea && !selectPosition && !checkBan)
   {
      return _price.OpenLongParams(price,sl,tp,expiration);
   }

   return false;
}


bool CSubExpert::CheckOpenShort(double &price,double &sl,double &tp,datetime &expiration)
{
   if(!_signalShort)
      return false;

   bool isHaveOrder = IsHaveOrderShort();
   bool selectPosition = SelectPosition();
   bool checkArea = CheckAreaShort();
   bool checkBan = CheckBanShort();

   if(_signalShort && !isHaveOrder && checkArea && !selectPosition && !checkBan)
   {
      return _price.OpenShortParams(price,sl,tp,expiration);
   }

   return false;
}


bool CSubExpert::IsHaveOrderLong()
{
   int total = OrdersTotal();

   for(int i = total - 1; i >= 0; i--)
   {
      OrderGetTicket(i);
      ulong order_magic = OrderGetInteger(ORDER_MAGIC);
      string symbol = OrderGetString(ORDER_SYMBOL);
      int type = ENUM_ORDER_TYPE(OrderGetInteger(ORDER_TYPE));

      if(symbol != _Symbol)
         continue;

      if(type == ORDER_TYPE_BUY_LIMIT || type == ORDER_TYPE_BUY_STOP)
         if(order_magic == _expertType)
            return true;
   }

   return false;
}


bool CSubExpert::IsHaveOrderShort()
{
   int total = OrdersTotal();

   for(int i = total - 1; i >= 0; i--)
   {
      OrderGetTicket(i);
      ulong order_magic = OrderGetInteger(ORDER_MAGIC);
      string symbol = OrderGetString(ORDER_SYMBOL);
      int type = ENUM_ORDER_TYPE(OrderGetInteger(ORDER_TYPE));

      if(symbol != _Symbol)
         continue;

      if(type == ORDER_TYPE_SELL_LIMIT || type == ORDER_TYPE_SELL_STOP)
         if(order_magic == _expertType)
            return true;
   }

   return false;
}


bool CSubExpert::CheckUpdateOrderLong(COrderInfo *order_ptr, double &open, double &sl, double &tp, datetime &ex)
{
   if(Prices() == EMPTY_VALUE) return false;

   double point = _Point;
   bool isUpdate = MathAbs(order_ptr.PriceOpen() - _price.OrderOpenLong()) > point;
   isUpdate |= MathAbs(order_ptr.StopLoss() - _price.OrderStopLong()) > point;
   isUpdate |= MathAbs(order_ptr.TakeProfit() - _price.OrderTakeLong()) > point;
   isUpdate |= order_ptr.TimeExpiration() != _price.OrderExpirationLong();

   if(isUpdate) return(_price.OpenLongParams(open, sl, tp, ex));

   return false;
}


bool CSubExpert::CheckUpdateOrderShort(COrderInfo *order_ptr, double &open, double &sl, double &tp, datetime &ex)
{
   if(Prices() == EMPTY_VALUE) return false;

   double point = _Point;
   bool isUpdate = MathAbs(order_ptr.PriceOpen() - _price.OrderOpenShort()) > point;
   isUpdate |= MathAbs(order_ptr.StopLoss() - _price.OrderStopShort()) > point;
   isUpdate |= MathAbs(order_ptr.TakeProfit() - _price.OrderTakeShort()) > point;
   isUpdate |= order_ptr.TimeExpiration() != _price.OrderExpirationShort();

   if(isUpdate) return(_price.OpenShortParams(open, sl, tp, ex));

   return (false);
}


void CSubExpert::PositionClose(CPositionInfo* position)
{
   CTrade trade;
   trade.SetExpertMagicNumber(_expertType);
   trade.PositionClose(position.Ticket());
}


ulong CSubExpert::GetDealClosedTPLong()
{
   HistorySelect(iTime(_Symbol,_Period,1),TimeCurrent());

   for (int i = 0; i < HistoryDealsTotal(); i++)
   {
      ulong dealTicket = HistoryDealGetTicket(i);
      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
      long dealMagic = HistoryDealGetInteger(dealTicket,DEAL_MAGIC);
      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);
      long dealReason = HistoryDealGetInteger(dealTicket,DEAL_REASON);

      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_SELL && dealTypeEntry == DEAL_ENTRY_OUT && dealSymbol == _Symbol && dealReason  == DEAL_REASON_TP)
         return dealTicket;
   }
   return 0;
}


ulong CSubExpert::GetDealClosedTPShort()
{
   HistorySelect(iTime(_Symbol,_Period,1),TimeCurrent());

   for (int i = 0; i < HistoryDealsTotal(); i++)
   {
      ulong dealTicket = HistoryDealGetTicket(i);
      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
      long dealMagic = HistoryDealGetInteger(dealTicket,DEAL_MAGIC);
      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);
      long dealReason = HistoryDealGetInteger(dealTicket,DEAL_REASON);

      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_BUY && dealTypeEntry == DEAL_ENTRY_OUT && dealSymbol == _Symbol && dealReason  == DEAL_REASON_TP)
         return dealTicket;
   }
   return 0;
}


bool CSubExpert::CheckTimeCand()
{
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   return datetimeNow.min % (PeriodSeconds(_timeFrame) / 60) == 0;
}


bool CSubExpert::CheckDeal(long magicDeal,string dealSymbol,double resDeal)
{
   if(magicDeal == _expertType)
   {
      _arrCurr.AddDeal(dealSymbol,resDeal);
      return true;
   }

   return false;
}


string CSubExpert::ExpertResultToString()
{
   string result = "";
   result = _arrCurr.ResultToString();
   result = "Summ "+ EnumToString((EXPERT_TYPE)_expertType) + result;

   return result;
}


void CSubExpert::AddFrames()
{
   //if(!MQL5InfoInteger(MQL5_OPTIMIZATION))
   //   return;

   if(_signalLong || _signalShort)
      _price.AddFrames();

   if(_signalLong)
      _signal.AddFramesLong();

   if(_signalShort)
      _signal.AddFramesShort();

   if(SelectPosition())
      _trailing.AddFrames();
}


void CSubExpert::AddColumnNamesFrames()
{
   //if(!MQL5InfoInteger(MQL5_OPTIMIZATION))
   //   return;

   //_price.AddFrames();
   _signal.AddColumnNamesFrames();
   //_trailing.AddFrames();
}

