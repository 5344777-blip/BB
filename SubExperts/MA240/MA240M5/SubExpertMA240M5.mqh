#include "HeadMA240M5.mqh"

class CSubExpertMA240M5: public CSubExpert
{
   public: CSubExpertMA240M5();
   public: ~CSubExpertMA240M5();

   public: string ShortcutExpertType();

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong();
   public: virtual bool CheckBanShort();
};


CSubExpertMA240M5::CSubExpertMA240M5()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CMA240M5EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CMA240M5GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CMA240M5USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CMA240M5EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CMA240M5EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CMA240M5AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CMA240M5NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CMA240M5USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CMA240M5SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CMA240M5NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CMA240M5NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CMA240M5DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CMA240M5GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CMA240M5SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CMA240M5WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CMA240M5BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CMA240M5ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CMA240M5GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CMA240M5TESLA_Config());

   _signal = new CSignalMA240M5(GetPointer(_paramExpert));
   _price = new CPriceMA240M5(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotMA240M5();
   _trailing = new CTrailingMA240M5(GetPointer(_paramExpert));
   _posClose = new CPositionCloseMA240M5();
   _expertType = EXPERT_MA240M5;
   _timeFrame = PERIOD_M5;
}


CSubExpertMA240M5::~CSubExpertMA240M5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}


string CSubExpertMA240M5::ShortcutExpertType(){return "240M5";};


bool CSubExpertMA240M5::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   datetime goldStart = arrayGold.Total() > 0 ? gold.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(goldStart,TimeCurrent());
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


bool CSubExpertMA240M5::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);
   
   datetime goldStart = arrayGold.Total() > 0 ? gold.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(goldStart,TimeCurrent());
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


bool CSubExpertMA240M5::CheckBanLong()
{
   bool selectPositionGreen = false;
   bool selectPositionSpecial = false;
   bool selectPositionBBH1 = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionGreen = true;
            break;
         }
      if(EXPERT_BACKSPECIAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionSpecial = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBH1 = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   if(selectPositionGreen)
   {
      if(indexPosition < 120)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(indexPosition < 60)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 40)
         return true;
   }


   return false;
}


bool CSubExpertMA240M5::CheckBanShort()
{
   bool selectPositionGreen = false;
   bool selectPositionSpecial = false;
   bool selectPositionBBH1 = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_GREEN == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionGreen = true;
            break;
         }
      if(EXPERT_BACKSPECIAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionSpecial = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBH1 = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   if(selectPositionGreen)
   {
      if(indexPosition < 120)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(indexPosition < 60)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 40)
         return true;
   }


   return false;
}
