#include "HeadReversal.mqh"


class CSubExpertReversal: public CSubExpert
{
   public: CSubExpertReversal();
   public: ~CSubExpertReversal();

   public: string ShortcutExpertType();
   public: virtual bool CheckReversLong(int magic);
   public: virtual bool CheckReversShort(int magic);

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong();
   public: virtual bool CheckBanShort();
   public: virtual bool CheckConditionTPLong();
   public: virtual bool CheckConditionTPShort();
};


CSubExpertReversal::CSubExpertReversal()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CBBEURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CBBGBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CBBUSDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CBBEURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CBBEURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CBBAUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CBBNZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CBBUSDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CBBSPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CBBNQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CBBNIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CBBDAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CBBGOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CBBSILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CBBWTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBBBTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBBETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBBGBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBBTESLA_Config());
   
   _signal = new CSignalReversal(GetPointer(_paramExpert));
   _price = new CPriceReversal(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _money = new CMoneyLotReversal();
   _trailing = new CTrailingReversal(GetPointer(_paramExpert),_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _posClose = new CPositionCloseReversal();
   _expertType = EXPERT_REVERSAL;
   _timeFrame = PERIOD_M15;
}


CSubExpertReversal::~CSubExpertReversal()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertReversal::ShortcutExpertType(){return "Rev15";};


bool CSubExpertReversal::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();

   switch(magic)
   {
      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 90)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Lower(indexPosition) > PointATR(350))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertReversal::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();

   switch(magic)
   {
      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 90)
            return true;

         if(bb_120M15.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(350))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertReversal::CheckAreaLong()
{
   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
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


bool CSubExpertReversal::CheckAreaShort()
{
   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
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


bool CSubExpertReversal::CheckBanLong()
{
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;
   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBB = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(selectPositionBB)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(100) && indexPosition < 30)
         return true;
   }


   return false;
}


bool CSubExpertReversal::CheckBanShort()
{
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;
   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBB = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(selectPositionBB)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(100) && indexPosition < 30)
         return true;
   }


   return false;
}


bool CSubExpertReversal::CheckConditionTPLong()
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


bool CSubExpertReversal::CheckConditionTPShort()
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
