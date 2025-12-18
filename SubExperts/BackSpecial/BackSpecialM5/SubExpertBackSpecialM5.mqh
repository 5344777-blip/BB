#include "HeadBackSpecialM5.mqh"

class CSubExpertBackSpecialM5: public CSubExpert
{
   public: CSubExpertBackSpecialM5();
   public: ~CSubExpertBackSpecialM5();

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


CSubExpertBackSpecialM5::CSubExpertBackSpecialM5()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CBackSpecialM5EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CBackSpecialM5GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CBackSpecialM5USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CBackSpecialM5EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CBackSpecialM5EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CBackSpecialM5AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CBackSpecialM5NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CBackSpecialM5USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CBackSpecialM5SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CBackSpecialM5NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CBackSpecialM5NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CBackSpecialM5DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CBackSpecialM5GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CBackSpecialM5SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CBackSpecialM5WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBackSpecialM5BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBackSpecialM5ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBackSpecialM5GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBackSpecialM5TESLA_Config());

   _signal = new CSignalBackSpecialM5(GetPointer(_paramExpert));
   _price = new CPriceBackSpecialM5(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotBackSpecialM5();
   _trailing = new CTrailingBackSpecialM5(GetPointer(_paramExpert));
   _posClose = new CPositionCloseBackSpecialM5();
   _expertType = EXPERT_BACKSPECIALM5;
   _timeFrame = PERIOD_M5;
}


CSubExpertBackSpecialM5::~CSubExpertBackSpecialM5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBackSpecialM5::ShortcutExpertType(){return "BSpe15";};


bool CSubExpertBackSpecialM5::CheckReversLong(int magic)
{
   if(!_signalShort) return false;


   return false;
}


bool CSubExpertBackSpecialM5::CheckReversShort(int magic)
{
   if(!_signalLong) return false;


   return false;
}


bool CSubExpertBackSpecialM5::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);
   int countDealsMagenta = 0;

   datetime lastMagentaStart = wave.GetArrayMagenta().Total() > 0 ? lastMagenta.Start() : 0;

   HistorySelect(lastMagentaStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      CDealInfo myDeals;
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_BUY && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         countDealsMagenta += 1;
   }

   if(countDealsMagenta >= 2)
      return false;


   return true;
}


bool CSubExpertBackSpecialM5::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);
   int countDealsMagenta = 0;

   datetime lastMagentaStart = wave.GetArrayMagenta().Total() > 0 ? lastMagenta.Start() : 0;

   HistorySelect(lastMagentaStart,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      CDealInfo myDeals;
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_SELL && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         countDealsMagenta += 1;
   }

   if(countDealsMagenta >= 2)
      return false;


   return true;
}


bool CSubExpertBackSpecialM5::CheckBanLong()
{
   bool selectPositionGreen = false;
   bool selectPosition240 = false;
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;


   return false;
}


bool CSubExpertBackSpecialM5::CheckBanShort()
{
   bool selectPositionGreen = false;
   bool selectPosition240 = false;
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;


   return false;
}


bool CSubExpertBackSpecialM5::CheckConditionTPLong()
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


bool CSubExpertBackSpecialM5::CheckConditionTPShort()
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
