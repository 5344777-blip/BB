#include "HeadGreenH1.mqh"

class CSubExpertGreenH1: public CSubExpert
{
   public: CSubExpertGreenH1();
   public: ~CSubExpertGreenH1();

   public: string ShortcutExpertType();
   public: virtual bool CheckReversLong(int magic);
   public: virtual bool CheckReversShort(int magic);
   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
};

CSubExpertGreenH1::CSubExpertGreenH1()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CGreenH1EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CGreenH1GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CGreenH1USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CGreenH1EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CGreenH1EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CGreenH1AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CGreenH1NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CGreenH1USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CGreenH1SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CGreenH1NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CGreenH1NIKK225_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CGreenH1GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CGreenH1SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CGreenH1WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CGreenH1BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CGreenH1ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CGreenH1GBPJPY_Config());

   _signal = new CSignalGreenH1(GetPointer(_paramExpert));
   _price = new CPriceGreenH1(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotGreenH1();
   _trailing = new CTrailingGreenH1(GetPointer(_paramExpert));
   _posClose = new CPositionCloseGreenH1();
   _expertType = EXPERT_GREENH1;
   _timeFrame = PERIOD_M15;
}

CSubExpertGreenH1::~CSubExpertGreenH1()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}

string CSubExpertGreenH1::ShortcutExpertType(){return "GreenH1";};


bool CSubExpertGreenH1::CheckReversLong(int magic)
{
   if(!_signalShort) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();

   switch(magic)
   {
      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 10 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 10 && iClose(_Symbol,PERIOD_M15,0) - MA_240M15.MA(indexPosition) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_BREAK:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 0 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Upper(indexPosition) > PointATR(100))
            return true;


         return false;
      }
      break;

      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Lower(indexPosition) > PointATR(800))
            return true;

         if(indexPosition > 120)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Lower(indexPosition) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - bb_120M15.Middle(indexPosition) > PointATR(300))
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

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(0))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 60)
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

         if(indexPosition > 70)
            return true;

         if(iClose(_Symbol,PERIOD_M5,0) - position.PriceOpen() > PointATR(600))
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


bool CSubExpertGreenH1::CheckReversShort(int magic)
{
   if(!_signalLong) return false;

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();

   switch(magic)
   {
      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 10 && bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 10 && MA_240M15.MA(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(400))
            return true;


         return false;
      }
      break;

      case EXPERT_BREAK:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 0 && bb_120M15.Lower(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(100))
            return true;


         return false;
      }
      break;

      case EXPERT_BB:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110 && bb_120M15.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;

         if(indexPosition > 120)
            return true;

         if(bb_120M15.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_REVERSAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 40)
            return true;

         if(bb_120M15.Middle(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(300))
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

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(0))
            return true;


         return false;
      }
      break;

      case EXPERT_BBM5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 60)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(700))
            return true;


         return false;
      }
      break;

      case EXPERT_MA240M5:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

         if(indexPosition > 70)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M5,0) > PointATR(600))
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


bool CSubExpertGreenH1::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL)
      return  false;

   int countDealsGreen = 0;

   datetime greendtPenetraition = wave.TotalGreenDays() > 0 ? green.dtPenetraition : 0;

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

   if(countDealsGreen >= 1)
      return false;


   return true;
}


bool CSubExpertGreenH1::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL)
      return  false;

   int countDealsGreen = 0;
   datetime greendtPenetraition = wave.TotalGreenDays() > 0 ? green.dtPenetraition : 0;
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

   if(countDealsGreen >= 1)
      return false;


   return true;
}
