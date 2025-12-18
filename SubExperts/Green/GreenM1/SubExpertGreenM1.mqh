#include "HeadGreenM1.mqh"

class CSubExpertGreenM1: public CSubExpert
{
   public: CSubExpertGreenM1();
   public: ~CSubExpertGreenM1();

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

CSubExpertGreenM1::CSubExpertGreenM1()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CGreenM1EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CGreenM1GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CGreenM1USDJPY_Config());
   if(InpSymbol == EURGBP)  _paramExpert = new CConfig(new CGreenM1EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CGreenM1EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CGreenM1AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CGreenM1NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CGreenM1USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CGreenM1SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CGreenM1NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CGreenM1NIKK225_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CGreenM1GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CGreenM1SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CGreenM1WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CGreenM1BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CGreenM1ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CGreenM1GBPJPY_Config());

   _signal = new CSignalGreenM1(GetPointer(_paramExpert));
   _price = new CPriceGreenM1(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _money = new CMoneyLotGreenM1();
   _trailing = new CTrailingGreenM1(GetPointer(_paramExpert),_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().border);
   _posClose = new CPositionCloseGreenM1();
   _expertType = EXPERT_GREENM1;
   _timeFrame = PERIOD_M1;
}

CSubExpertGreenM1::~CSubExpertGreenM1()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertGreenM1::ShortcutExpertType(){return "Gre1";};


bool CSubExpertGreenM1::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomMA *MA_240M1 = ExtExpert.GetMA_240_M1();

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   switch(magic)
   {
      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(800))
            return true;

         if(indexPosition > 50)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(1000))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && iClose(_Symbol,PERIOD_M15,0) - MA_240M15.MA(indexPosition) > PointATR(900))
            return true;

         if(indexPosition > 120)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - MA_240M15.MA(indexPosition) > PointATR(1000))
            return true;


         return false;
      }
      break;

      case EXPERT_BREAK:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 60 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Upper(indexPosition) > PointATR(800))
            return true;

         if(indexPosition > 80)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Upper(indexPosition) > PointATR(1300))
            return true;


         return false;
      }
      break;

      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Lower(indexPosition) > PointATR(800))
            return true;

         if(indexPosition > 90)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Lower(indexPosition) > PointATR(1600))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 45 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(1000))
            return true;

         if(indexPosition > 50)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_BBH1:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && iClose(_Symbol,PERIOD_M15,0) - BB_120H1.Lower(indexPosition) > PointATR(1800))
            return true;

         if(indexPosition > 140)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - BB_120H1.Lower(indexPosition) > PointATR(2000))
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

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(500))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 80)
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

         if(indexPosition > 130)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSALM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 0)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(0))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertGreenM1::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomMA *MA_240M1 = ExtExpert.GetMA_240_M1();

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   switch(magic)
   {
      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40 && bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;

         if(indexPosition > 50)
            return true;

         if(bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1000))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && MA_240M15.MA(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(900))
            return true;

         if(indexPosition > 120)
            return true;

         if(MA_240M15.MA(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1000))
            return true;


         return false;
      }

      case EXPERT_BREAK:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 60 && bb_120M15.Lower(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;

         if(indexPosition > 80)
            return true;

         if(bb_120M15.Lower(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1300))
            return true;


         return false;
      }
      break;

      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80 && bb_120M15.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;

         if(indexPosition > 90)
            return true;

         if(bb_120M15.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1600))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 45 && bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1000))
            return true;

         if(indexPosition > 50)
            return true;

         if(bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_BBH1:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && BB_120H1.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1800))
            return true;

         if(indexPosition > 140)
            return true;

         if(BB_120H1.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(2000))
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

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(500))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 80)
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

         if(indexPosition > 130)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSALM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 0)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(0))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertGreenM1::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreen == NULL)
      return  false;

   if(lastMagenta == NULL)
      return  false;

   int countDealsMagenta = 0;
   int countDealsGreen = 0;

   datetime lastMagentaStart = wave.GetArrayMagenta().Total() > 0 ? lastMagenta.Start() : 0;
   datetime greendtPenetraition = wave.TotalGreenDays() > 0 ? green.dtPenetraition : 0;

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

   HistorySelect(greendtPenetraition,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      CDealInfo myDeals;
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_BUY && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         countDealsGreen += 1;
   }

   CDealInfo myDeals;
   HistorySelect(iTime(_Symbol,PERIOD_M1,1) - 10 * 15 * 60,TimeCurrent());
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

   if(countDealsGreen >= 2)
      return false;

   if(countDealsMagenta >= 3)
      return false;


   return true;
}


bool CSubExpertGreenM1::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreen == NULL)
      return  false;

   if(lastMagenta == NULL)
      return  false;

   int countDealsMagenta = 0;
   int countDealsGreen = 0;

   datetime lastMagentaStart = wave.GetArrayMagenta().Total() > 0 ? lastMagenta.Start() : 0;
   datetime greendtPenetraition = wave.TotalGreenDays() > 0 ? green.dtPenetraition : 0;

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

   HistorySelect(greendtPenetraition,TimeCurrent());
   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      long dealType = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_TYPE);
      long dealEntry = HistoryDealGetInteger(HistoryDealGetTicket(i),DEAL_ENTRY);
      CDealInfo myDeals;
      myDeals.Ticket(HistoryDealGetTicket(i));
      int dealMagic = (int)myDeals.Magic();
      string dealSymbol = myDeals.Symbol();

      if(dealType == DEAL_TYPE_SELL && dealEntry == DEAL_ENTRY_IN && dealMagic == ExpertType() && dealSymbol == _Symbol)
         countDealsGreen += 1;
   }

   CDealInfo myDeals;
   HistorySelect(iTime(_Symbol,PERIOD_M1,1) - 10 * 15 * 60,TimeCurrent());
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

   if(countDealsGreen >= 2)
      return false;

   if(countDealsMagenta >= 3)
      return false;


   return true;
}


bool CSubExpertGreenM1::CheckBanLong()
{
   bool selectPosition120 = false;
   bool selectPosition240 = false;
   bool selectPositionBBH1 = false;
   bool selectPositionBB = false;
   bool selectPositionRev = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition120 = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPosition240 = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBBH1 = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_SELL)
         {
            selectPositionBB = true;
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

   if(selectPosition120)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPosition240)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(1000) && indexPosition < 30)
         return true;
   }

   if(selectPositionBB)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(900) && indexPosition < 60)
         return true;
   }

   if(selectPositionRev)
   {
      if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) < PointATR(1000) && indexPosition < 100)
         return true;
   }


   return false;
}


bool CSubExpertGreenM1::CheckBanShort()
{
   bool selectPosition120 = false;
   bool selectPosition240 = false;
   bool selectPositionBBH1 = false;
   bool selectPositionBB = false;
   bool selectPositionRev = false;
   uint total = PositionsTotal();
   CPositionInfo position;

   for(uint i = 0; i < total; i++)
   {
      string position_symbol = PositionGetSymbol(i);
      if(EXPERT_MA120 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition120 = true;
            break;
         }
      if(EXPERT_MA240 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPosition240 = true;
            break;
         }
      if(EXPERT_BBH1 == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBBH1 = true;
            break;
         }
      if(EXPERT_BB == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionBB = true;
            break;
         }
      if(EXPERT_REVERSAL == PositionGetInteger(POSITION_MAGIC) && position_symbol == _Symbol)
         if(position.PositionType() == POSITION_TYPE_BUY)
         {
            selectPositionRev = true;
            break;
         }
   }

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(selectPosition120)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(700) && indexPosition < 80)
         return true;
   }

   if(selectPosition240)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(1000) && indexPosition < 30)
         return true;
   }

   if(selectPositionBB)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(900) && indexPosition < 60)
         return true;
   }

   if(selectPositionRev)
   {
      if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() < PointATR(1000) && indexPosition < 100)
         return true;
   }


   return false;
}


bool CSubExpertGreenM1::CheckConditionTPLong()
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


bool CSubExpertGreenM1::CheckConditionTPShort()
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
