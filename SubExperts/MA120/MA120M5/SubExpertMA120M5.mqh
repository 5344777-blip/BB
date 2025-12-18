#include "HeadMA120M5.mqh"

class CSubExpertMA120M5: public CSubExpert
{
   public: CSubExpertMA120M5();
   public: ~CSubExpertMA120M5();

   public: string ShortcutExpertType();
   public: virtual bool CheckReversLong(int magic);
   public: virtual bool CheckReversShort(int magic);
   public: virtual bool CheckAreaLong();
   public: virtual bool CheckAreaShort();
};


CSubExpertMA120M5::CSubExpertMA120M5()
{
   if(InpSymbol == EURUSD) _paramExpert = new CConfig(new CMA120M5EURUSD_Config());
   if(InpSymbol == GBPUSD) _paramExpert = new CConfig(new CMA120M5GBPUSD_Config());
   if(InpSymbol == USDJPY) _paramExpert = new CConfig(new CMA120M5USDJPY_Config());
   if(InpSymbol == EURGBP) _paramExpert = new CConfig(new CMA120M5EURGBP_Config());
   if(InpSymbol == EURCHF) _paramExpert = new CConfig(new CMA120M5EURCHF_Config());
   if(InpSymbol == AUDUSD) _paramExpert = new CConfig(new CMA120M5AUDUSD_Config());
   if(InpSymbol == NZDUSD) _paramExpert = new CConfig(new CMA120M5NZDUSD_Config());
   if(InpSymbol == USDCAD) _paramExpert = new CConfig(new CMA120M5USDCAD_Config());
   if(InpSymbol == SPX500) _paramExpert = new CConfig(new CMA120M5SPX500_Config());
   if(InpSymbol == NQ100) _paramExpert = new CConfig(new CMA120M5NQ100_Config());
   if(InpSymbol == NIKK225) _paramExpert = new CConfig(new CMA120M5NIKK225_Config());
   if(InpSymbol == GOLD) _paramExpert = new CConfig(new CMA120M5GOLD_Config());
   if(InpSymbol == SILVER) _paramExpert = new CConfig(new CMA120M5SILVER_Config());
   if(InpSymbol == WTI) _paramExpert = new CConfig(new CMA120M5WTI_Config());
   if(InpSymbol == BTCUSD) _paramExpert = new CConfig(new CMA120M5BTCUSD_Config());
   if(InpSymbol == ETHUSD) _paramExpert = new CConfig(new CMA120M5ETHUSD_Config());
   if(InpSymbol == GBPJPY) _paramExpert = new CConfig(new CMA120M5GBPJPY_Config());
   if(InpSymbol == DAX) _paramExpert = new CConfig(new CMA120M5DAX_Config());
   if(InpSymbol == TESLA) _paramExpert = new CConfig(new CMA120M5TESLA_Config());

   _signal = new CSignalMA120M5(GetPointer(_paramExpert));
   _price = new CPriceMA120M5(_paramExpert.GetSetParam().curr_TP,_paramExpert.GetSetParam().curr_SL,_paramExpert.GetSetParam().SL_Border);
   _money = new CMoneyLotMA120M5();
   _trailing = new CTrailingMA120M5(GetPointer(_paramExpert));
   _posClose = new CPositionCloseMA120M5();
   _expertType = EXPERT_MA120M5;
   _timeFrame = PERIOD_M5;
}


CSubExpertMA120M5::~CSubExpertMA120M5()
{
   delete _signal;
   delete _price;
   delete _money;
   delete _trailing;
   delete _posClose;
}


string CSubExpertMA120M5::ShortcutExpertType(){return "MA120M5";};


bool CSubExpertMA120M5::CheckReversLong(int magic)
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

         if(indexPosition > 90)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - BB_120H1.Lower(indexPosition) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80 && iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(500))
            return true;

         if(indexPosition > 80)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(500))
            return true;


         return false;
      }
      break;

      case EXPERT_BACKSPECIAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110)
            return true;

         if(iClose(_Symbol,PERIOD_M15,0) - position.PriceOpen() > PointATR(800))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertMA120M5::CheckReversShort(int magic)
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

         if(indexPosition > 90)
            return true;

         if(BB_120H1.Upper(indexPosition) - iClose(_Symbol,PERIOD_M15,0) > PointATR(1100))
            return true;


         return false;
      }
      break;

      case EXPERT_MA120:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 80 && position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(500))
            return true;

         if(indexPosition > 80)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(500))
            return true;


         return false;
      }
      break;

      case EXPERT_BACKSPECIAL:
      {
         CPositionInfo position;
         int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

         if(indexPosition > 110)
            return true;

         if(position.PriceOpen() - iClose(_Symbol,PERIOD_M15,0) > PointATR(800))
            return true;


         return false;
      }
      break;


      default : return false;
   }
}


bool CSubExpertMA120M5::CheckAreaLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);

   datetime blueStart = arrayBlue.Total() > 0 ? blue.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(blueStart,TimeCurrent());
   double countDeals = 0;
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


bool CSubExpertMA120M5::CheckAreaShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);

   datetime blueStart = arrayBlue.Total() > 0 ? blue.Start() : 0;

   CDealInfo myDeals;
   HistorySelect(blueStart,TimeCurrent());
   double countDeals = 0;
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
