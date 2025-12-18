#include "HeadBBM5.mqh"

class CSubExpertBBM5: public CSubExpert
{
   public: CSubExpertBBM5();
   public: ~CSubExpertBBM5();

   public: string ShortcutExpertType();

   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
   public: virtual bool CheckBanLong();
   public: virtual bool CheckBanShort();
};


CSubExpertBBM5::CSubExpertBBM5()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CBBM5EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CBBM5GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CBBM5USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CBBM5EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CBBM5EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CBBM5AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CBBM5NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CBBM5USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CBBM5SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CBBM5NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CBBM5NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CBBM5DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CBBM5GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CBBM5SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CBBM5WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBBM5BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBBM5ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBBM5GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBBM5TESLA_Config());

   _signal = new CSignalBBM5(GetPointer(_paramExpert));
   _price = new CPriceBBM5(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotBBM5();
   _trailing = new CTrailingBBM5(GetPointer(_paramExpert),_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _posClose = new CPositionCloseBBM5();
   _expertType = EXPERT_BBM5;
   _timeFrame = PERIOD_M5;
}


CSubExpertBBM5::~CSubExpertBBM5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBBM5::ShortcutExpertType(){return "BB5";};


bool CSubExpertBBM5::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(arrayAqua.Total() < 1 || !aqua.Into() || aqua.IsSpecial())
      return false;

   datetime aquaStart = arrayAqua.Total() > 0 ? aqua.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(aquaStart,TimeCurrent());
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


bool CSubExpertBBM5::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(arrayAqua.Total() < 1 || !aqua.Into() || aqua.IsSpecial())
      return false;

   datetime aquaStart = arrayAqua.Total() > 0 ? aqua.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(aquaStart,TimeCurrent());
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


bool CSubExpertBBM5::CheckBanLong()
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
      if(indexPosition < 180)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) < PointATR(200) && indexPosition < 240)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 60)
         return true;
   }


   return false;
}


bool CSubExpertBBM5::CheckBanShort()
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
      if(indexPosition < 180)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() < PointATR(200) && indexPosition < 240)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(indexPosition < 60)
         return true;
   }


   return false;
}
