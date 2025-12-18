#include "HeadBreakM5.mqh"

class CSubExpertBreakM5: public CSubExpert
{
   public: CSubExpertBreakM5();
   public: ~CSubExpertBreakM5();

   public: string ShortcutExpertType();

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong();
   public: virtual bool CheckBanShort();
};

CSubExpertBreakM5::CSubExpertBreakM5()
{
   int optTP = 2000;
   int optSL = 240;
   int optBorder = 350;

   if(InpSymbol == EURUSD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5EURUSD_Config());};
   if(InpSymbol == GBPUSD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5GBPUSD_Config());};
   if(InpSymbol == USDJPY) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5USDJPY_Config());};
   if(InpSymbol == EURGBP) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5EURGBP_Config());};
   if(InpSymbol == EURCHF) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5EURCHF_Config());};
   if(InpSymbol == AUDUSD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5AUDUSD_Config());};
   if(InpSymbol == NZDUSD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5NZDUSD_Config());};
   if(InpSymbol == USDCAD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5USDCAD_Config());};
   if(InpSymbol == SPX500) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5SPX500_Config());};
   if(InpSymbol == NQ100) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5NQ100_Config());};
   if(InpSymbol == NIKK225) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5NIKK225_Config());};
   if(InpSymbol == DAX) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5DAX_Config());};
   if(InpSymbol == GOLD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5GOLD_Config());};
   if(InpSymbol == SILVER) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5SILVER_Config());};
   if(InpSymbol == WTI) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5WTI_Config());};
      
   if(InpSymbol == BTCUSD) {optTP = 1400; optSL = 100; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5BTCUSD_Config());};

   if(InpSymbol == ETHUSD) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5ETHUSD_Config());};
   if(InpSymbol == GBPJPY) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5GBPJPY_Config());};
   if(InpSymbol == TESLA) {optTP = 2000; optSL = 240; optBorder = 350;
      _paramExpert = new CConfig(new CBreakM5TESLA_Config());};

   if(InpWhichPrintOrModel == _FILTERS)
      optSL = _paramExpert.GetSetParam().SL_filters;

   _signal = new CSignalBreakM5(GetPointer(_paramExpert));
   _price = new CPriceBreakM5(optTP,optSL,optBorder);
   _money = new CMoneyLotBreakM5();
   _trailing = new CTrailingBreakM5(GetPointer(_paramExpert),optTP,optSL,optBorder);
   _posClose = new CPositionCloseBreakM5();
   _expertType = EXPERT_BREAKM5;
   _timeFrame = PERIOD_M5;
}

CSubExpertBreakM5::~CSubExpertBreakM5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBreakM5::ShortcutExpertType(){return "Br5";};


bool CSubExpertBreakM5::CheckAreaLong()
{
   CDealInfo myDeals;
   HistorySelect(iTime(_Symbol,PERIOD_M5,1) - 10 * 5 * 60,TimeCurrent());
   int j = HistoryDealsTotal();
   for (int i = 0; i < j; i++)
   {
      double dealProfit = HistoryDealGetDouble(HistoryDealGetTicket(i),DEAL_PROFIT);
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_SELL && dealSymbol == _Symbol)
         return false;
   }

//   HistorySelect(iTime(_Symbol,PERIOD_M5,1) - 35 * 15 * 60,TimeCurrent());
//   j = HistoryDealsTotal();
//   for (int i = 0; i < j; i++)
//   {
//      double dealProfit = HistoryDealGetDouble(HistoryDealGetTicket(i),DEAL_PROFIT);
//      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
//      long dealTypeEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
//      myDeals.Ticket(HistoryDealGetTicket(i));
//      int dealMagic = (int)myDeals.Magic();
//      string dealSymbol = myDeals.Symbol();
//
//      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_SELL && dealTypeEntry == DEAL_ENTRY_OUT && dealProfit > 0 && dealSymbol == _Symbol)
//         return false;
//   }


   return true;
}


bool CSubExpertBreakM5::CheckAreaShort()
{
   CDealInfo myDeals;
   HistorySelect(iTime(_Symbol,PERIOD_M5,1) - 10 * 5 * 60,TimeCurrent());
   int j = HistoryDealsTotal();
   for (int i = 0; i < j; i++)
   {
      double dealProfit = HistoryDealGetDouble(HistoryDealGetTicket(i),DEAL_PROFIT);
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_BUY && dealSymbol == _Symbol)
         return false;
   }

//   HistorySelect(iTime(_Symbol,PERIOD_M5,1) - 35 * 15 * 60,TimeCurrent());
//   j = HistoryDealsTotal();
//   for (int i = 0; i < j; i++)
//   {
//      double dealProfit = HistoryDealGetDouble(HistoryDealGetTicket(i),DEAL_PROFIT);
//      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
//      long dealTypeEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
//      myDeals.Ticket(HistoryDealGetTicket(i));
//      int dealMagic = (int)myDeals.Magic();
//      string dealSymbol = myDeals.Symbol();
//
//      if(dealMagic == ExpertType() && dealType == DEAL_TYPE_BUY && dealTypeEntry == DEAL_ENTRY_OUT && dealProfit > 0 && dealSymbol == _Symbol)
//         return false;
//   }


   return true;
}


bool CSubExpertBreakM5::CheckBanLong()
{
   bool selectPositionBBBull = false;
   bool selectPositionBBBear = false;
   bool selectPositionBBH1 = false;
   bool selectPosition240Bull = false;
   bool selectPosition240Bear = false;
   bool selectPosition120Bull = false;
   bool selectPosition120Bear = false;
   bool selectPositionBBM5 = false;
   bool selectPosition240M5 = false;
   bool selectPositionSpecial = false;
   bool selectPositionGreenBull = false;
   bool selectPositionGreenBear = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);

      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionGreenBull = true;
            break;
         }
      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionGreenBear = true;
            break;
         }
      if(EXPERT_BACKSPECIAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionSpecial = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBBull = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBBear = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBH1 = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition240Bull = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition240Bear = true;
            break;
         }
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition120Bull = true;
            break;
         }
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition120Bear = true;
            break;
         }
      if(EXPERT_BBM5 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBM5 = true;
            break;
         }
      if(EXPERT_MA240M5 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition240M5 = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   if(selectPositionSpecial)
   {
      if(indexPosition < 80)
         return true;
   }

   if(selectPositionGreenBull)
   {
      if(indexPosition < 180)
         return true;
   }

   if(selectPositionGreenBear)
   {
      if(indexPosition < 230)
         return true;
   }

   if(selectPositionBBBull)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(400) && indexPosition < 70)
         return true;

      if(indexPosition < 20)
         return true;
   }

   if(selectPositionBBBear)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(200) && indexPosition < 100)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 90)
         return true;
   }

   if(selectPosition240Bull)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(300) && indexPosition < 40)
         return true;

      if(indexPosition < 20)
         return true;
   }
   if(selectPosition240Bear)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(300) && indexPosition < 100)
         return true;
   }

   if(selectPosition120Bull)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(300) && indexPosition < 25)
         return true;

   }

   if(selectPosition120Bear)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(100) && indexPosition < 10)
         return true;

   }
   if(selectPositionBBM5)
   {
      if(indexPosition < 20)
         return true;
   }

   if(selectPosition240M5)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(200) && indexPosition < 150)
         return true;

      if(indexPosition < 20)
         return true;
   }


   return false;
}


bool CSubExpertBreakM5::CheckBanShort()
{
   bool selectPositionBBBull = false;
   bool selectPositionBBBear = false;
   bool selectPositionBBH1 = false;
   bool selectPosition120Bull = false;
   bool selectPosition120Bear = false;
   bool selectPosition240Bull = false;
   bool selectPosition240Bear = false;
   bool selectPositionBBM5 = false;
   bool selectPosition240M5 = false;
   bool selectPositionSpecial = false;
   bool selectPositionGreenBull = false;
   bool selectPositionGreenBear = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);

      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)

         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionGreenBear = true;
            break;
         }
      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionGreenBull = true;
            break;
         }
      if(EXPERT_BACKSPECIAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionSpecial = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBBear = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBBull = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBH1 = true;
            break;
         }
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition120Bear = true;
            break;
         }
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition120Bull = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition240Bear = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition240Bull = true;
            break;
         }
      if(EXPERT_BBM5 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBM5 = true;
            break;
         }
      if(EXPERT_MA240M5 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition240M5 = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   if(selectPositionSpecial)
   {
      if(indexPosition < 80)
         return true;
   }

   if(selectPositionGreenBear)
   {
      if(indexPosition < 180)
         return true;
   }

   if(selectPositionGreenBull)
   {
      if(indexPosition < 230)
         return true;
   }

   if(selectPositionBBBear)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(400) && indexPosition < 70)
         return true;

      if(indexPosition < 20)
         return true;
   }

   if(selectPositionBBBull)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(200) && indexPosition < 100)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 90)
         return true;
   }

   if(selectPosition240Bear)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(300) && indexPosition < 40)
         return true;

      if(indexPosition < 20)
         return true;
   }

   if(selectPosition240Bull)
   {
      if(indexPosition < 100)
         return true;
   }

   if(selectPosition120Bear)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(300) && indexPosition < 25)
         return true;
   }

   if(selectPosition120Bull)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(100) && indexPosition < 10)
         return true;

   }

   if(selectPositionBBM5)
   {
      if(indexPosition < 20)
         return true;
   }

   if(selectPosition240M5)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(200) && indexPosition < 150)
         return true;

      if(indexPosition < 20)
         return true;
   }


   return false;
}
