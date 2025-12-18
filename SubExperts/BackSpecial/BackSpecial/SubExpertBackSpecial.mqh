#include "HeadBackSpecial.mqh"

class CSubExpertBackSpecial: public CSubExpert
{
   public: CSubExpertBackSpecial();
   public: ~CSubExpertBackSpecial();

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


CSubExpertBackSpecial::CSubExpertBackSpecial()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CBackSpecialEURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CBackSpecialGBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CBackSpecialUSDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CBackSpecialEURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CBackSpecialEURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CBackSpecialAUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CBackSpecialNZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CBackSpecialUSDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CBackSpecialSPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CBackSpecialNQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CBackSpecialNIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CBackSpecialDAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CBackSpecialGOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CBackSpecialSILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CBackSpecialWTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBackSpecialBTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBackSpecialETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBackSpecialGBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBackSpecialTESLA_Config());

   _signal = new CSignalBackSpecial(GetPointer(_paramExpert));
   _price = new CPriceBackSpecial(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotBackSpecial();
   _trailing = new CTrailingBackSpecial(GetPointer(_paramExpert));
   _posClose = new CPositionCloseBackSpecial();
   _expertType = EXPERT_BACKSPECIAL;
   _timeFrame = PERIOD_M15;
}


CSubExpertBackSpecial::~CSubExpertBackSpecial()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBackSpecial::ShortcutExpertType(){return "BSpe15";};


bool CSubExpertBackSpecial::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   return false;
}


bool CSubExpertBackSpecial::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   return false;
}


bool CSubExpertBackSpecial::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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


bool CSubExpertBackSpecial::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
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


bool CSubExpertBackSpecial::CheckBanLong()
{
   bool selectPositionGreen = false;
   bool selectPosition240 = false;
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;


   return false;
}


bool CSubExpertBackSpecial::CheckBanShort()
{
   bool selectPositionGreen = false;
   bool selectPosition240 = false;
   bool selectPositionBB = false;
   uint total = PositionsTotal();
   CPositionInfo position;


   return false;
}


bool CSubExpertBackSpecial::CheckConditionTPLong()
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


bool CSubExpertBackSpecial::CheckConditionTPShort()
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
