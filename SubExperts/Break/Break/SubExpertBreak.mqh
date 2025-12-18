#include "HeadBreak.mqh"

class CSubExpertBreak: public CSubExpert
{
   public: CSubExpertBreak();
   public: ~CSubExpertBreak();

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


CSubExpertBreak::CSubExpertBreak()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CBreakEURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CBreakGBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CBreakUSDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CBreakEURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CBreakEURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CBreakAUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CBreakNZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CBreakUSDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CBreakSPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CBreakNQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CBreakNIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CBreakDAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CBreakGOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CBreakSILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CBreakWTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBreakBTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBreakETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBreakGBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBreakTESLA_Config());

   _signal = new CSignalBreak(GetPointer(_paramExpert));
   _price = new CPriceBreak(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotBreak();
   _trailing = new CTrailingBreak(GetPointer(_paramExpert));
   _posClose = new CPositionCloseBreak();
   _expertType = EXPERT_BREAK;
   _timeFrame = PERIOD_M15;
}

CSubExpertBreak::~CSubExpertBreak()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBreak::ShortcutExpertType(){return "Br15";};


bool CSubExpertBreak::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   switch(magic)
   {
      case EXPERT_MA120:
         return false;
      break;

      case EXPERT_MA240:
         return false;
      break;

      case EXPERT_BREAKM5:
         return false;
      break;

      case EXPERT_BB:
         return false;
      break;

      default : return false;
   }
}


bool CSubExpertBreak::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   switch(magic)
   {
      case EXPERT_MA120:
         return false;
      break;

      case EXPERT_MA240:
         return false;
      break;

      case EXPERT_BREAKM5:
         return false;
      break;

      case EXPERT_BB:
         return false;
      break;

      default : return false;
   }
}


bool CSubExpertBreak::CheckAreaLong()
{
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   datetime purpleStart = arrayPurple.Total() > 0 ? purple.Start() : 0;
   
   CDealInfo myDeals;
   HistorySelect(purpleStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_BUY && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         return false;
   }

   return true;
}


bool CSubExpertBreak::CheckAreaShort()
{
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   datetime purpleStart = arrayPurple.Total() > 0 ? purple.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(purpleStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_SELL && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         return false;
   }

   return true;
}


bool CSubExpertBreak::CheckBanLong()
{
//   bool selectPosition120 = false;
//   bool selectPosition240 = false;
//   bool selectPositionBB = false;
//   bool selectPositionBreakM5 = false;
//   uint total = PositionsTotal();
//   CPositionInfo position;
//   for(uint i = 0; i < total; i++)
//   {
//      string position_symbol = PositionGetSymbol(i);
//      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_BUY)
//         {
//            selectPosition240 = true;
//            break;
//         }
//      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_BUY)
//         {
//            selectPositionBB = true;
//            break;
//         }
//      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_BUY)
//         {
//            selectPosition120 = true;
//            break;
//         }
//      if(EXPERT_BREAKM5 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_BUY)
//         {
//            selectPositionBreakM5 = true;
//            break;
//         }
//   }
//
//   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//   if(selectPosition240)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(500) && indexPosition < 50)
//         return true;
//
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(350) && indexPosition < 15)
//         return true;
//   }
//
//   if(selectPositionBB)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(300) && indexPosition < 15)
//         return true;
//
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(800) && indexPosition < 40)
//         return true;
//   }
//
//   if(selectPosition120)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(600) && indexPosition < 45)
//         return true;
//
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(400) && indexPosition < 15)
//         return true;
//   }
//
//   if(selectPositionBreakM5)
//   {
//      if(indexPosition < 0)
//         return true;
//
//   }


   return false;
}


bool CSubExpertBreak::CheckBanShort()
{
//   bool selectPosition120 = false;
//   bool selectPosition240 = false;
//   bool selectPositionBB = false;
//   bool selectPositionBreakM5 = false;
//   uint total = PositionsTotal();
//   CPositionInfo position;
//   for(uint i = 0; i < total; i++)
//   {
//      string position_symbol = PositionGetSymbol(i);
//      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_SELL)
//         {
//            selectPosition240 = true;
//            break;
//         }
//      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_SELL)
//         {
//            selectPositionBB = true;
//            break;
//         }
//      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_SELL)
//         {
//            selectPosition120 = true;
//            break;
//         }
//      if(EXPERT_BREAKM5 == PositionGetInteger(POSITION_MAGIC)  && position_symbol == _Symbol)
//         if(position.PositionType() == POSITION_TYPE_SELL)
//         {
//            selectPositionBreakM5 = true;
//            break;
//         }
//   }
//
//   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//   if(selectPosition240)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(500) && indexPosition < 50)
//         return true;
//
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(350) && indexPosition < 15)
//         return true;
//   }
//
//   if(selectPositionBB)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(300) && indexPosition < 15)
//         return true;
//
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(800) && indexPosition < 40)
//         return true;
//   }
//
//   if(selectPosition120)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(600) && indexPosition < 45)
//         return true;
//
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(400) && indexPosition < 15)
//         return true;
//   }
//
//   if(selectPositionBreakM5)
//   {
//      if(indexPosition < 0)
//         return true;
//
//   }


   return false;
}


bool CSubExpertBreak::CheckConditionTPLong()
{
//   ulong dealTicket = GetDealClosedTPLong();
//
//   if(dealTicket == 0)
//      return false;
//
//   double profitDeal = HistoryDealGetDouble(dealTicket,DEAL_PROFIT);
//   datetime timeClosePosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
//   HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID);
//   HistorySelectByPosition(HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID));
//
//   for (int i = 0; i < HistoryDealsTotal(); i++)
//   {
//      dealTicket = HistoryDealGetTicket(i);
//      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
//      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
//      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);
//
//      if(dealType == DEAL_TYPE_BUY && dealTypeEntry == DEAL_ENTRY_IN && dealSymbol == _Symbol)
//         break;
//   }
//
//   datetime timeOpenPosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);

   //if(profitDeal > 150 && timeClosePosition - timeOpenPosition > 60 * 60 * 5)
   //   return true;

   return false;
}


bool CSubExpertBreak::CheckConditionTPShort()
{
//   ulong dealTicket = GetDealClosedTPShort();
//
//   if(dealTicket == 0)
//      return false;
//
//   double profitDeal = HistoryDealGetDouble(dealTicket,DEAL_PROFIT);
//   datetime timeClosePosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);
//   HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID);
//   HistorySelectByPosition(HistoryDealGetInteger(dealTicket,DEAL_POSITION_ID));
//
//   for (int i = 0; i < HistoryDealsTotal(); i++)
//   {
//      dealTicket = HistoryDealGetTicket(i);
//      long dealType = HistoryDealGetInteger(dealTicket,DEAL_TYPE);
//      long dealTypeEntry = HistoryDealGetInteger(dealTicket,DEAL_ENTRY);
//      string dealSymbol = HistoryDealGetString(dealTicket,DEAL_SYMBOL);
//
//      if(dealType == DEAL_TYPE_SELL && dealTypeEntry == DEAL_ENTRY_IN && dealSymbol == _Symbol)
//         break;
//   }
//
//   datetime timeOpenPosition = (datetime)HistoryDealGetInteger(dealTicket,DEAL_TIME);

   //if(profitDeal > 150 && timeClosePosition - timeOpenPosition > 60 * 60 * 5)
   //   return true;

   return false;
}
