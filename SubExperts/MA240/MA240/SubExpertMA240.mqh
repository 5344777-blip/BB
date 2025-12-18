#include "HeadMA240.mqh"
#include "HeadMA240.mqh"

class CSubExpertMA240: public CSubExpert
{
   public: CSubExpertMA240();
   public: ~CSubExpertMA240();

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


CSubExpertMA240::CSubExpertMA240()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CMA240EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CMA240GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CMA240USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CMA240EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CMA240EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CMA240AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CMA240NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CMA240USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CMA240SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CMA240NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CMA240NIKK225_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CMA240DAX_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CMA240GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CMA240SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CMA240WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CMA240BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CMA240ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CMA240GBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CMA240TESLA_Config());

   _signal = new CSignalMA240(GetPointer(_paramExpert));
   _price = new CPriceMA240(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotMA240();
   _trailing = new CTrailingMA240(GetPointer(_paramExpert));
   _posClose = new CPositionCloseMA240();
   _expertType = EXPERT_MA240;
   _timeFrame = PERIOD_M15;
}


CSubExpertMA240::~CSubExpertMA240()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}


string CSubExpertMA240::ShortcutExpertType(){return "240";};


bool CSubExpertMA240::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   switch(magic)
   {
      case EXPERT_BBH1:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - BB_120H1.Lower(indexPosition) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_GREEN:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40 && iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(800))
            return true;

         if(indexPosition > 50)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(900))
            return true;


         return false;
      }
      break;

      case EXPERT_BACKSPECIAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 50 && iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(600))
            return true;

         if(indexPosition > 70)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(800))
            return true;


         return false;
      }
      break;


      case EXPERT_BREAKM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 30)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 30)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(600))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240M5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 10)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(0))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSALM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 50)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(500))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertMA240::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   switch(magic)
   {
      case EXPERT_BBH1:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80)
            return true;

         if(BB_120H1.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_GREEN:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40 && position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;

         if(indexPosition > 50)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(900))
            return true;


         return false;
      }
      break;

      case EXPERT_BACKSPECIAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 50 && position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(600))
            return true;

         if(indexPosition > 70)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;


         return false;
      }
      break;

      case EXPERT_BREAKM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 30)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 30)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(600))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240M5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 10)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(0))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSALM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 50)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(500))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertMA240::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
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


bool CSubExpertMA240::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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


bool CSubExpertMA240::CheckBanLong()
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

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(selectPositionGreen)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(700) && indexPosition < 20)
         return true;
   }


   return false;
}


bool CSubExpertMA240::CheckBanShort()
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

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(selectPositionGreen)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPositionSpecial)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPositionBBH1)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(700) && indexPosition < 20)
         return true;
   }


   return false;
}


bool CSubExpertMA240::CheckConditionTPLong()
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

   if(priceOut - priceIn > PointATR(1100) && timeClosePosition - timeOpenPosition > 100 * 60 * 15)
      return true;

   if(priceOut - priceIn > PointATR(700) && timeClosePosition - timeOpenPosition > 160 * 60 * 15)
      return true;


   return false;
}


bool CSubExpertMA240::CheckConditionTPShort()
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

   if(priceIn - priceOut > PointATR(1100) && timeClosePosition - timeOpenPosition > 100 * 60 * 15)
      return true;

   if(priceIn - priceOut > PointATR(700) && timeClosePosition - timeOpenPosition > 160 * 60 * 15)
      return true;


   return false;
}

