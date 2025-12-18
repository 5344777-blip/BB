#include "HeadBB.mqh"

class CSubExpertBB: public CSubExpert
{
   public: CSubExpertBB();
   public: ~CSubExpertBB();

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


CSubExpertBB::CSubExpertBB()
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
   if(InpSymbol == WTI)_paramExpert = new CConfig(new CBBWTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CBBBTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CBBETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CBBGBPJPY_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CBBTESLA_Config());

   _signal = new CSignalBB(GetPointer(_paramExpert));
   _price = new CPriceBB(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotBB();
   _trailing = new CTrailingBB(GetPointer(_paramExpert));
   _posClose = new CPositionCloseBB();
   _expertType = EXPERT_BB;
   _timeFrame = PERIOD_M15;
}


CSubExpertBB::~CSubExpertBB()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertBB::ShortcutExpertType(){return "BB15";};


bool CSubExpertBB::CheckReversLong(int magic)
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
//needs Quality test
         if(indexPosition > 100)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - BB_120H1.Lower(indexPosition) > PointATR(1500))
            return true;


         return false;
      }
      break;
 
      case EXPERT_GREEN:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 90 && iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(500))
            return true;

         if(indexPosition > 110)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(600))
            return true;


         return false;
      }
      break;

      case EXPERT_BACKSPECIAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 100)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_BREAKM5:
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

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 10)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(700))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240M5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 30)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(300))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSALM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 90)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(1000))
            return true;


         return false;
      }
      break;

      default : return false;
   }
}


bool CSubExpertBB::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   switch(magic)
   {
//      case EXPERT_BBH1:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//         if(indexPosition > 100)
//            return true;
//
//         if(BB_120H1.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1500))
//            return true;
//
//
//         return false;
//      }
//      break;
//
//      case EXPERT_GREEN:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//         if(indexPosition > 90 && position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(500))
//            return true;
//
//         if(indexPosition > 110)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(600))
//            return true;
//
//         return false;
//      }
//      break;
//
//      case EXPERT_BACKSPECIAL:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//         if(indexPosition > 100)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(400))
//            return true;
//
//         return false;
//      }
//      break;
//
//      case EXPERT_BREAKM5:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
//
//         if(indexPosition > 10)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(0))
//            return true;
//
//
//         return false;
//      }
//      break;
//
//      case EXPERT_BBM5:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
//
//         if(indexPosition > 10)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(700))
//            return true;
//
//
//         return false;
//      }
//      break;
//
//      case EXPERT_MA240M5:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
//
//         if(indexPosition > 30)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(300))
//            return true;
//
//
//         return false;
//      }
//      break;
//
//      case EXPERT_REVERSALM5:
//      {
//         CPositionInfo position;
//         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
//
//         if(indexPosition > 90)
//            return true;
//
//         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(1000))
//            return true;
//
//
//         return false;
//      }
//      break;
//
//
      default : return false;
   }
}


bool CSubExpertBB::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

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


bool CSubExpertBB::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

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


bool CSubExpertBB::CheckBanLong()
{
   bool selectPositionGreen = false;
   bool selectPositionSpecial = false;
   bool selectPositionBBH1 = false;
   bool selectPositionRev = false;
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
      if(EXPERT_REVERSAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionRev = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

//   if(selectPositionGreen)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(1000) && indexPosition < 110)
//         return true;
//   }
//
//   if(selectPositionSpecial)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(1000) && indexPosition < 110)
//         return true;
//   }
//
//   if(selectPositionBBH1)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(1000) && indexPosition < 100)
//         return true;
//   }
//
//   if(selectPositionRev)
//   {
//      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(100) && indexPosition < 100)
//         return true;
//
//      if(indexPosition < 10)
//         return true;
//   }


   return false;
}


bool CSubExpertBB::CheckBanShort()
{
   bool selectPositionGreen = false;
   bool selectPositionSpecial = false;
   bool selectPositionBBH1 = false;
   bool selectPositionRev = false;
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
      if(EXPERT_REVERSAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionRev = true;
            break;
         }
   }

//   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//   if(selectPositionGreen)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(1000) && indexPosition < 110)
//         return true;
//   }
//
//   if(selectPositionSpecial)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(1000) && indexPosition < 110)
//         return true;
//   }
//
//   if(selectPositionBBH1)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(1000) && indexPosition < 100)
//         return true;
//   }
//
//   if(selectPositionRev)
//   {
//      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(100) && indexPosition < 100)
//         return true;
//
//      if(indexPosition < 10)
//         return true;
//   }


   return false;
}


bool CSubExpertBB::CheckConditionTPLong()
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
   
   //if(priceOut - priceIn > PointATR(700) && timeClosePosition - timeOpenPosition > 500 * 60 * 5)
   //   return true;


   return false;
}


bool CSubExpertBB::CheckConditionTPShort()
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
//   
//   if(priceIn - priceOut > PointATR(700) && timeClosePosition - timeOpenPosition > 500 * 60 * 5)
//      return true;


   return false;
}
