#ifndef FLAG_COMPIL
#define FLAG_COMPIL

#property copyright "Copyright 2025, Art Algo Project"
#property version   "1.0"
//Originally developed during a commercial collaboration.
//No formal IP assignment agreement was signed.

#include "ExpertAdvanced\ExpertAdvanced.mqh"
//
//#include "ExpertAdvanced\ExpertAdvancedDAX.mqh"
//#include "ExpertAdvanced\ExpertAdvancedGBPUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedUSDJPY.mqh"
//#include "ExpertAdvanced\ExpertAdvancedEURUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedEURGBP.mqh"
#include "ExpertAdvanced\ExpertAdvancedBTCUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedAUDUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedETHUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedEURCHF.mqh"
//#include "ExpertAdvanced\ExpertAdvancedGOLD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedNIKK225.mqh"
//#include "ExpertAdvanced\ExpertAdvancedNQ100.mqh"
//#include "ExpertAdvanced\ExpertAdvancedNZDUSD.mqh"
//#include "ExpertAdvanced\ExpertAdvancedSILVER.mqh"
//#include "ExpertAdvanced\ExpertAdvancedTESLA.mqh"
//#include "ExpertAdvanced\ExpertAdvancedSPX500.mqh"
//#include "ExpertAdvanced\ExpertAdvancedUSDCAD.mqh"
//
//#include "ExpertAdvanced\ExpertAdvancedGBPJPY.mqh"
//#include "ExpertAdvanced\ExpertAdvancedWTI.mqh"


#include "login.mqh"
#include "md5hash.mqh"

#include "EnumSymbol.mqh"

#include "Helpers\ArrayIndicators.mqh"

#resource "Indicator\\AdaptiveBB.ex5"
#property tester_indicator "::Indicator\\AdaptiveBB.ex5"

#resource "Indicator\\MA.ex5"
#property tester_indicator "::Indicator\\MA.ex5"

#resource "Indicator\\ATR_new.ex5"
#property tester_indicator "::Indicator\\ATR_new.ex5"

#resource "Indicator\\Bar.ex5"
#property tester_indicator "::Indicator\\Bar.ex5"

#resource "Indicator\\ATR_Price.ex5"
#property tester_indicator "::Indicator\\ATR_Price.ex5"

datetime initTime = 0;
double PointATR(double point,int index = 1){ return point * 0.001 * ATR(index);}
double ATR(int index){ return( ExtExpert._ATR.GetData(0,index));}

double PointATR_P(double point,int index = 1){ return point * 0.001 * ATR_P(index);}
double ATR_P(int index){ return( ExtExpert._ATR_Price.GetData(0,index));}

CExpertAdvanced* ExtExpert;
CArrayIndicators ExtArrInd;
string directoryName = "Data";

enum EXPERT_TYPE
{
   EXPERT_ALL = 0,
   EXPERT_BB = 3003,
   EXPERT_BREAK = 3000,
   EXPERT_GREEN = 3005,
   EXPERT_MA120 = 3001,
   EXPERT_MA240 = 3002,
   EXPERT_BACKSPECIAL = 3004,
   EXPERT_REVERSAL = 3006,
   EXPERT_BBM1 = 1003,
   EXPERT_BREAKM1 = 1000,
   EXPERT_GREENM1 = 1005,
   EXPERT_MA120M1 = 1001,
   EXPERT_MA240M1 = 1002,
   EXPERT_REVERSALM1 = 1006,
   EXPERT_BBM5 = 2003,
   EXPERT_BREAKM5 = 2000,
   EXPERT_GREENM5 = 2005,
   EXPERT_MA120M5 = 2001,
   EXPERT_MA240M5 = 2002,
   EXPERT_REVERSALM5 = 2006,
   EXPERT_BACKSPECIALM5 = 2004,
   EXPERT_BBM30 = 5003,
   EXPERT_BREAKM30 = 5000,
   EXPERT_GREENM30 =5005,
   EXPERT_BBH1 = 4004,
   EXPERT_MA120H1 = 4001,
   EXPERT_GREENH1 = 4005
};


//--- inputs for expert
input string Expert_Title = "WavesAI";// Document name

bool Expert_EveryTick = false;
input ENUM_SYMBOL InpSymbol;
input EXPERT_TYPE InpExpertTypeSignal;
input bool FixedOpenLot = false;
sinput bool InpPrintDealInfo = true;

//input double InpSubLotM30 = 0.1;
input double InpSubLotM15 = 0.1;
input double InpSubLotM5 = 0.1;
//input double InpSubLotM1 = 0.1;
input double InpSubLotH1 = 0.1;

input double test1 = 0;
input double test2 = 0;

int OnInit()
{
//   long accountLogin = AccountInfoInteger(ACCOUNT_LOGIN);
//   string loginStr = IntegerToString(accountLogin);
//   uchar bytes[];
//   StringToCharArray(loginStr, bytes, 0, StringLen(loginStr));
//
//   CMD5Hash  md5;
//   string md5Login = md5.Hash(bytes, ArraySize(bytes));
//   bool flag = false;
//   for(int i = 0; i < ArraySize(login); i++)
//   {
//      if(login[i] == md5Login)
//         flag = true;
//   }
//   if(!flag)
//      return(INIT_FAILED);
//
//   if(InpSymbol == DAX) ExtExpert = new CExpertAdvancedDAX();
//   if(InpSymbol == GBPUSD) ExtExpert = new CExpertAdvancedGBPUSD();
//   if(InpSymbol == USDJPY) ExtExpert = new CExpertAdvancedUSDJPY();
//   if(InpSymbol == EURUSD) ExtExpert = new CExpertAdvancedEURUSD();
//   if(InpSymbol == EURGBP) ExtExpert = new CExpertAdvancedEURGBP();
   if(InpSymbol == BTCUSD) ExtExpert = new CExpertAdvancedBTCUSD();
   //if(InpSymbol == AUDUSD) ExtExpert = new CExpertAdvancedAUDUSD();
   //if(InpSymbol == ETHUSD) ExtExpert = new CExpertAdvancedETHUSD();
   //if(InpSymbol == EURCHF) ExtExpert = new CExpertAdvancedEURCHF();
   //if(InpSymbol == GOLD) ExtExpert = new CExpertAdvancedGOLD();
   //if(InpSymbol == NIKK225) ExtExpert = new CExpertAdvancedNIKK225();
   //if(InpSymbol == NQ100) ExtExpert = new CExpertAdvancedNQ100();
   //if(InpSymbol == NZDUSD) ExtExpert = new CExpertAdvancedNZDUSD();
   //if(InpSymbol == SILVER) ExtExpert = new CExpertAdvancedSILVER();
   //if(InpSymbol == SPX500) ExtExpert = new CExpertAdvancedSPX500();
   //if(InpSymbol == TESLA) ExtExpert = new CExpertAdvancedTESLA();
   //if(InpSymbol == USDCAD) ExtExpert = new CExpertAdvancedUSDCAD();
   //if(InpSymbol == GBPJPY) ExtExpert = new CExpertAdvancedGBPJPY();
   //if(InpSymbol == WTI) ExtExpert = new CExpertAdvancedWTI();

   if(!ExtExpert.Init(Symbol(),Period(),Expert_EveryTick,InpExpertTypeSignal))
   {
      printf(__FUNCTION__+": error initializing expert");
      ExtExpert.Deinit();
      return(INIT_FAILED);
   }

   if(!ExtExpert.ValidationSettings())
   {
      ExtExpert.Deinit();
      return(INIT_FAILED);
   }

   if(!ExtExpert.InitIndicators())
   {
      printf(__FUNCTION__+": error initializing indicators");
      ExtExpert.Deinit();
      return(INIT_FAILED);
   }

   if(!ExtExpert.InitTrend())
   {
      printf(__FUNCTION__+": error initializing indicators");
      ExtExpert.Deinit();
      return(INIT_FAILED);
   }

   int file_handle = FileOpen("Data" + "//" + "IndVal.csv",FILE_WRITE|FILE_CSV);
   FileClose(file_handle);

   initTime = TimeCurrent();


   return(INIT_SUCCEEDED);
}
//+------------------------------------------------------------------+
//| Deinitialization function of the expert                          |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
{
   ExtExpert.Deinit();
   delete ExtExpert;
}
//+---------------------------------------------M5-------------------+
//| "Tick" event handler function                                    |
//+------------------------------------------------------------------+
void OnTick()
{
   ExtExpert.OnTick();
}
//+------------------------------------------------------------------+
//| "Trade" event handler function                                   |
//+------------------------------------------------------------------+
void OnTrade()
{
   ExtExpert.OnTrade();
}
//+------------------------------------------------------------------+
//| "Timer" event handler function                                   |
//+------------------------------------------------------------------+
void OnTimer()
{
   ExtExpert.OnTimer();
}
//+------------------------------------------------------------------+


//+------------------------------------------------------------------+
//| Начало оптимизации                                               |
//+------------------------------------------------------------------+
void OnTesterInit()
{
   string name="InpPrintDealInfo";
   bool inpPrintDealInfoEnable; 
   long inpPrintDealInfoValue,inpPrintDealInfoStart,inpPrintDealInfoStep,inpPrintDealInfoStop;
   ParameterGetRange(name,inpPrintDealInfoEnable,inpPrintDealInfoValue,inpPrintDealInfoStart,inpPrintDealInfoStep,inpPrintDealInfoStop);
   Print(name," ",inpPrintDealInfoEnable," ",inpPrintDealInfoValue," ",inpPrintDealInfoStart," ",inpPrintDealInfoStep," ",inpPrintDealInfoStop," "," :\n");

   if(inpPrintDealInfoValue == 1)
   {
      ParameterSetRange(name,true,1,0,1,1);
      ParameterGetRange(name,inpPrintDealInfoEnable,inpPrintDealInfoValue,inpPrintDealInfoStart,inpPrintDealInfoStep,inpPrintDealInfoStop);
      Print(name," ",inpPrintDealInfoEnable," ",inpPrintDealInfoValue," ",inpPrintDealInfoStart," ",inpPrintDealInfoStep," ",inpPrintDealInfoStop," "," :\n");
   }

   Print(__FUNCTION__,"(): Start Optimization \n-----------");
}


bool FrameAdd_Period()
{
   MqlDateTime strTimeStart;
   MqlDateTime strTimeFinisht;
   TimeToStruct(initTime,strTimeStart);
   TimeToStruct(TimeCurrent(),strTimeFinisht);
   char stat_fil[];
   StringToCharArray(IntegerToString(strTimeStart.day) + "." + IntegerToString(strTimeStart.mon) + "." + IntegerToString(strTimeStart.year) +
               "_" + IntegerToString(strTimeFinisht.day) + "." + IntegerToString(strTimeFinisht.mon) + "." + IntegerToString(strTimeFinisht.year),stat_fil);

   return FrameAdd("Period",1,0,stat_fil);
}


bool FrameAdd_DealInfo(string suffix = "")
{
   CDealInfo myDeals;
   HistorySelect(0,TimeCurrent());

   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      myDeals.Ticket(HistoryDealGetTicket(i));

      int indexBar = iBarShift(_Symbol,PERIOD_CURRENT,myDeals.Time());
      string timeDeal = myDeals.Entry() == DEAL_ENTRY_IN ? TimeToString(iTime(_Symbol,PERIOD_CURRENT,indexBar),TIME_DATE|TIME_SECONDS) : TimeToString(myDeals.Time(),TIME_DATE|TIME_SECONDS);
      char stat_fil[];

      StringToCharArray(IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " + 
                        timeDeal + " " + EnumToString(myDeals.DealType()) + " " +
                        EnumToString(myDeals.Entry()) + " " + DoubleToString(myDeals.Price()) + " " +
                        IntegerToString(myDeals.PositionId()) + " " +
                        DoubleToString(myDeals.Volume()) + " " +
                        DoubleToString(myDeals.Profit()) + " " +
                        DoubleToString(myDeals.Commission()) + " " +
                        DoubleToString(myDeals.Swap()),stat_fil);

      if(!FrameAdd("DealInfo" + suffix,1,0,stat_fil))
         return false;
   }

   char stat_fil[];
   StringToCharArray("InpNumberBar" + " " +
                     "InpTarget" + " " + 
                     "Date"+ " " +
                     "Time" + " " +
                     "Type" + " " +
                     "Entry" + " " +
                     "PriceOpen" + " " +
                     "ID" + " " +
                     "Volume" + " " +
                     "Profit" + " " +
                     "Commission" + " " +
                     "Swap", stat_fil);

   if(!FrameAdd("DealInfo" + suffix + "_ColumnNames",1,0,stat_fil))
      return false;

   return true;
}


bool FrameAdd_OHLCT(string suffix = "")
{
   CDealInfo myDeals_ENTRY_IN;
   CDealInfo myDeals_ENTRY_OUT;
   HistorySelect(0,TimeCurrent());

   for(int i = 0; i < HistoryDealsTotal(); i++)
   {
      myDeals_ENTRY_IN.Ticket(HistoryDealGetTicket(i));

      if(myDeals_ENTRY_IN.Entry() != DEAL_ENTRY_IN)
         continue;

      for(int j = i + 1; j < i + 4; j++)
      {
         myDeals_ENTRY_OUT.Ticket(HistoryDealGetTicket(j));

         if(myDeals_ENTRY_OUT.Entry() == DEAL_ENTRY_OUT && myDeals_ENTRY_IN.PositionId() == myDeals_ENTRY_OUT.PositionId())
         {
            int indexIn = iBarShift(_Symbol,PERIOD_CURRENT,myDeals_ENTRY_IN.Time());
            int indexOut = iBarShift(_Symbol,PERIOD_CURRENT,myDeals_ENTRY_OUT.Time());
            char stat_fil[];

            for(int k = indexOut; k <= indexIn; k++)
            {
               StringToCharArray(IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " + 
                                 DoubleToString(iOpen(_Symbol,PERIOD_CURRENT,k)) + " " + DoubleToString(iHigh(_Symbol,PERIOD_CURRENT,k)) + " " +
                                 DoubleToString(iLow(_Symbol,PERIOD_CURRENT,k)) + " " + DoubleToString(iClose(_Symbol,PERIOD_CURRENT,k)) + " " +
                                 TimeToString(iTime(_Symbol,PERIOD_CURRENT,k),TIME_DATE|TIME_SECONDS) + " " + IntegerToString(myDeals_ENTRY_IN.PositionId()),stat_fil);

               if(!FrameAdd("OHLCT" + suffix,1,0,stat_fil))
                  return false;
            }
            break;
         }
      }
   }

   char stat_fil[];
   StringToCharArray("InpNumberBar" + " " + 
                     "InpTarget" + " " + 
                     "Open" + " " +
                     "High" + " " +
                     "Low" + " " +
                     "Close" + " " +
                     "Date" + " " +
                     "Time" + " " +
                     "ID", stat_fil);

   if(!FrameAdd("OHLCT" + suffix + "_ColumnNames",1,0,stat_fil))
      return false;

   return true;
}


//+------------------------------------------------------------------+
//| Обработчик события окончания тестирования                        |
//+------------------------------------------------------------------+
double OnTester()
{
   if(InpPrintDealInfo)
   {
      FrameAdd_Period();
      FrameAdd_DealInfo("_Profit");
      FrameAdd_OHLCT("_Profit");

      return 0;
   }

   if((InpWhichPrintOrModel == _PRICE && InpNumberBarPrint == 1) || (InpWhichPrintOrModel ==_FILTERS_ML) || (InpWhichPrintOrModel ==_FILTERS_ALL))
   {
      FrameAdd_Period();
      FrameAdd_DealInfo();
      FrameAdd_OHLCT();
   }

   return 0;
}

int ix = 0;
//+------------------------------------------------------------------+
//| Очередной проход оптимизации                                     |
//+------------------------------------------------------------------+
void OnTesterPass()
{
   Print(__FUNCTION__,"(): ix: "+IntegerToString(ix));
   ix++;
}

string TmpFileName(string name,string ext)
{
   string fn = name + "." + ext;
   int n = 0;
   while(FileIsExist(directoryName + "//" + fn))
   {
      n++;
      fn = name + "(" + IntegerToString(n) + ")." + ext;
   }
   return(fn);
}


string CreateNameMainFile(string suffix = "")
{
   if(!FrameFirst())
      Print(__FUNCTION__,"(): Error frame");

   FrameFilter("Period",ULONG_MAX);

   string name = "";  // Публичное имя/метка фрейма
   ulong pass = 0;   // Номер прохода в оптимизации, на котором добавлен фрейм
   long id = 0;   // Публичный id фрейма
   double val = 0.0; // Одиночное числовое значение фрейма
   char stat_fil[];

   if(!FrameNext(pass,name,id,val,stat_fil))
      Print(__FUNCTION__,"(): Error frame for Period");
   string period = CharArrayToString(stat_fil);
   string strTimeStart = "";
   string strTimeFinisht = "";

   string fileExt = "csv"; // расширение файла
   string strNameMainFile = EnumToString(InpExpertTypeSignal) + "_" + EnumToString(InpSymbol) + EnumToString(InpWhichPrintOrModel) + "_";
   strNameMainFile += period;
   strNameMainFile += suffix;
   strNameMainFile = TmpFileName(strNameMainFile,fileExt);
   int file_handle_main = FileOpen(directoryName + "//" + strNameMainFile,FILE_WRITE|FILE_CSV);
   FileWrite(file_handle_main,strNameMainFile);
   FileClose(file_handle_main);

   return strNameMainFile;
}

//+------------------------------------------------------------------+
//| Завершение оптимизации                                           |
//+------------------------------------------------------------------+
void OnTesterDeinit()
{
   string name="InpPrintDealInfo"; 
   bool inpPrintDealInfoEnable; 
   long inpPrintDealInfoValue,inpPrintDealInfoStart,inpPrintDealInfoStep,inpPrintDealInfoStop; 
   ParameterGetRange(name,inpPrintDealInfoEnable,inpPrintDealInfoValue,inpPrintDealInfoStart,inpPrintDealInfoStep,inpPrintDealInfoStop); 
   Print(name," ",inpPrintDealInfoEnable," ",inpPrintDealInfoValue," ",inpPrintDealInfoStart," ",inpPrintDealInfoStep," ",inpPrintDealInfoStop," "," :\n");

   string strNameMainFile = CreateNameMainFile();
   string fileExt = "csv";

   if(inpPrintDealInfoEnable)
   {
      WriteFrameToFile(strNameMainFile,fileExt,"DealInfo" + "_Profit");
      WriteFrameToFile(strNameMainFile,fileExt,"OHLCT" + "_Profit");
      return;
   }

   WriteFrameToFile(strNameMainFile,fileExt,"DealInfo");
   WriteFrameToFile(strNameMainFile,fileExt,"OHLCT");

   if(InpWhichPrintOrModel == _PRICE)
   {
      WriteFrameToFile(strNameMainFile,fileExt,"TP_Long");
      WriteFrameToFile(strNameMainFile,fileExt,"TP_Short");
      WriteFrameToFile(strNameMainFile,fileExt,"SL_Long");
      WriteFrameToFile(strNameMainFile,fileExt,"SL_Short");
      WriteFrameToFile(strNameMainFile,fileExt,"Indicators");

      return;
   }

   if((InpWhichPrintOrModel == _FILTERS_ML) || (InpWhichPrintOrModel ==_FILTERS_ALL))
   {
      WriteFrameToFile(strNameMainFile,fileExt,"Filters");

      return;
   }
}


void WriteFrameToFile(string strNameMainFile,string fileExt,string frameName)
{
   string fileNameUnique = strNameMainFile;
   StringReplace(fileNameUnique,"." + fileExt,"");
   fileNameUnique = fileNameUnique + "_" + frameName;

   int countBigFiles = 0;

   int file_handle_main = FileOpen(directoryName + "//" + strNameMainFile,FILE_READ|FILE_WRITE|FILE_CSV);
   FileSeek(file_handle_main,0,SEEK_END);
   FileWrite(file_handle_main,fileNameUnique + "_" + IntegerToString(countBigFiles) + "." + fileExt);
   FileClose(file_handle_main);

   FrameFilter(frameName + "_ColumnNames",ULONG_MAX);
   string name = "";
   ulong pass = 0;
   long id = 0;
   double val = 0.0;
   char columnNames[];

   if(!FrameNext(pass,name,id,val,columnNames))
      Print(__FUNCTION__,"(): Error frame for " + frameName + "_ColumnNames");

   int file_handle = FileOpen(directoryName + "//" + fileNameUnique + "_" + IntegerToString(countBigFiles) +  "." + fileExt,FILE_WRITE|FILE_CSV);
   FileWrite(file_handle,CharArrayToString(columnNames));

   FrameFilter(frameName,ULONG_MAX);
   char stat_fil[];

   while(FrameNext(pass,name,id,val,stat_fil))
   {
      if(FileSize(file_handle) > 20000000)
      {
         countBigFiles++;
         StringReplace(fileNameUnique,"." + fileExt,"");
         file_handle_main = FileOpen(directoryName + "//" + strNameMainFile,FILE_READ|FILE_WRITE|FILE_CSV);
         FileSeek(file_handle_main,0,SEEK_END);
         FileWrite(file_handle_main,fileNameUnique + "_"+ IntegerToString(countBigFiles) + "." + fileExt);
         FileClose(file_handle_main);

         FileClose(file_handle);
         file_handle = FileOpen(directoryName + "//" + fileNameUnique + "_" + IntegerToString(countBigFiles) + "." + fileExt,FILE_WRITE|FILE_CSV);
         FileWrite(file_handle,CharArrayToString(columnNames));
      }
      FileWrite(file_handle,CharArrayToString(stat_fil));
   }
   FileClose(file_handle);
}


#endif
