#include "HeadMA240M1.mqh"

class CSubExpertMA240M1: public CSubExpert
{
   public: CSubExpertMA240M1();
   public: ~CSubExpertMA240M1();

   public: string ShortcutExpertType();

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong();
   public: virtual bool CheckBanShort();
};


CSubExpertMA240M1::CSubExpertMA240M1()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CMA240M1EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CMA240M1GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CMA240M1USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CMA240M1EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CMA240M1EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CMA240M1AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CMA240M1NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CMA240M1USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CMA240M1SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CMA240M1NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CMA240M1NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CMA240M1DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CMA240M1GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CMA240M1SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CMA240M1WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CMA240M1BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CMA240M1ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CMA240M1GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CMA240M1TESLA_Config());

   _signal = new CSignalMA240M1(GetPointer(_paramExpert));
   _price = new CPriceMA240M1(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _money = new CMoneyLotMA240M1();
   _trailing = new CTrailingMA240M1(GetPointer(_paramExpert),_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _posClose = new CPositionCloseMA240M1();
   _expertType = EXPERT_MA240M1;
   _timeFrame = PERIOD_M1;
}


CSubExpertMA240M1::~CSubExpertMA240M1()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}


string CSubExpertMA240M1::ShortcutExpertType(){return "240M1";};


bool CSubExpertMA240M1::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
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


bool CSubExpertMA240M1::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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


bool CSubExpertMA240M1::CheckBanLong()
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


bool CSubExpertMA240M1::CheckBanShort()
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
