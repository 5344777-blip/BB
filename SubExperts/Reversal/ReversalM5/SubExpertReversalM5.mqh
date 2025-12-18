#include "HeadReversalM5.mqh"


class CSubExpertReversalM5: public CSubExpert
{
   public: CSubExpertReversalM5();
   public: ~CSubExpertReversalM5();

   public: string ShortcutExpertType();
   public: virtual bool CheckReversLong(int magic){return true;};
   public: virtual bool CheckReversShort(int magic){return true;};

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong(){return false;};;
   public: virtual bool CheckBanShort(){return false;};;
   public: virtual bool CheckConditionTPLong();
   public: virtual bool CheckConditionTPShort();
};
 

CSubExpertReversalM5::CSubExpertReversalM5()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CReversalM5EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CReversalM5GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CReversalM5USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CReversalM5EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CReversalM5EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CReversalM5AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CReversalM5NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CReversalM5USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CReversalM5SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CReversalM5NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CReversalM5NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CReversalM5DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CReversalM5GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CReversalM5SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CReversalM5WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CReversalM5BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CReversalM5ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CReversalM5GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CReversalM5TESLA_Config());

   _signal = new CSignalReversalM5(GetPointer(_paramExpert));
   _price = new CPriceReversalM5(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _money = new CMoneyLotReversalM5();
   _trailing = new CTrailingReversalM5(GetPointer(_paramExpert),_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _posClose = new CPositionCloseReversalM5();
   _expertType = EXPERT_REVERSALM5;
   _timeFrame = PERIOD_M5;
}

CSubExpertReversalM5::~CSubExpertReversalM5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertReversalM5::ShortcutExpertType(){return "Rev5";};


bool CSubExpertReversalM5::CheckAreaLong()
{
   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   datetime lastOrangeStart = arrayOrange.Total() > 0 ? lastOrange.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(lastOrangeStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         return false;
   }


   return true;  
}


bool CSubExpertReversalM5::CheckAreaShort()
{
   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   datetime lastOrangeStart = arrayOrange.Total() > 0 ? lastOrange.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(lastOrangeStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         return false;
   }


   return true;  
}


bool CSubExpertReversalM5::CheckConditionTPLong()
{
   ulong dealTicket = GetDealClosedTPLong();

   if(dealTicket == 0)
      return false;

   double priceOut = HistoryDealGetDouble(dealTicket,DEAL_PRICE);
   datetime timeClosePosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
   HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID);
   HistorySelectByPosition(HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID));

   for (int i = 0; i < HistoryDealsTotal(); i++)
   {
      dealTicket = HistoryDealGetTicket(i);
      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);

      if(dealType == DEAL_TYPE_BUY && dealTypeEntry == DEAL_ENTRY_IN && dealSymbol == _Symbol)
         break;
   }

   datetime timeOpenPosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
   double priceIn = HistoryDealGetDouble(dealTicket,DEAL_PRICE);
   
   if(priceOut - priceIn > PointATR(700) && timeClosePosition - timeOpenPosition > 500 * 60 * 5)
      return true;


   return false;
}


bool CSubExpertReversalM5::CheckConditionTPShort()
{
   ulong dealTicket = GetDealClosedTPShort();

   if(dealTicket == 0)
      return false;

   double priceOut = HistoryDealGetDouble(dealTicket,DEAL_PRICE);
   datetime timeClosePosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
   HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID);
   HistorySelectByPosition(HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID));

   for (int i = 0; i < HistoryDealsTotal(); i++)
   {
      dealTicket = HistoryDealGetTicket(i);
      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);

      if(dealType == DEAL_TYPE_SELL && dealTypeEntry == DEAL_ENTRY_IN && dealSymbol == _Symbol)
         break;
   }

   datetime timeOpenPosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
   double priceIn = HistoryDealGetDouble(dealTicket,DEAL_PRICE);
   
   if(priceIn - priceOut > PointATR(700) && timeClosePosition - timeOpenPosition > 500 * 60 * 5)
      return true;


   return false;
}
