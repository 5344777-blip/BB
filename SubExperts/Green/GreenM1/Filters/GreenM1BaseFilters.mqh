#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"

class CGreenM1BaseFilters:public COptObj_BaseFilter
{
   public: CGreenM1BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2();

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CGreenM1BaseFilters::CGreenM1BaseFilters()
{
   _minWeightForGroup = -6;
   _maxWeightForGroup = 6;
}


void CGreenM1BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240M1 = ExtExpert.GetMA_240_M1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CGreenDayBearAdvanced *greenBearM15 = waveBearM15.GetGreenDay(waveBearM15.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullM15 = waveBullM15.GetGreenDay(waveBullM15.TotalGreenDays() - 1);

   CArea *continueGreenBearM15 = (greenBearM15 != NULL) ? greenBearM15.GetContinue() : NULL;
   CArea *continueGreenBullM15 = (greenBullM15 != NULL) ? greenBullM15.GetContinue() : NULL;

   CMagentaBull* lastMagentaBullM15 = waveBullM15.GetArrayMagenta().At(waveBullM15.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBearM15 = waveBearM15.GetArrayMagenta().At(waveBearM15.GetArrayMagenta().Total() - 1);

   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);

   CGreenDayBearAdvanced *greenBearM1 = waveBearM1.GetGreenDay(waveBearM1.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullM1 = waveBullM1.GetGreenDay(waveBullM1.TotalGreenDays() - 1);
   CArea *continueGreenBearM1 = (greenBearM1 != NULL) ? greenBearM1.GetContinue() : NULL;
   CArea *continueGreenBullM1 = (greenBullM1 != NULL) ? greenBullM1.GetContinue() : NULL;

   CMagentaBull* lastMagentaBullM1 = waveBullM1.GetArrayMagenta().At(waveBullM1.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBearM1 = waveBearM1.GetArrayMagenta().At(waveBearM1.GetArrayMagenta().Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CGreenDayBearAdvanced *greenBearH1 = waveBearH1.GetGreenDay(waveBearH1.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullH1 = waveBullH1.GetGreenDay(waveBullH1.TotalGreenDays() - 1);
   CArea *continueGreenBearH1 = (greenBearH1 != NULL) ? greenBearH1.GetContinue() : NULL;
   CArea *continueGreenBullH1 = (greenBullH1 != NULL) ? greenBullH1.GetContinue() : NULL;

   int waveBullLengthM1 = (waveBullM1 != NULL) ? waveBullM1.Length() : 0;
   int waveBearLengthM1 = (waveBearM1 != NULL) ? waveBearM1.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int continueGreenBullLengthH1 = (continueGreenBullH1 != NULL) ? continueGreenBullH1.Length() : 0;
   int continueGreenBearLengthH1 = (continueGreenBearH1 != NULL) ? continueGreenBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool continueGreenBullIntoH1 = (continueGreenBullH1 != NULL) ? continueGreenBullH1.Into() : false;
   bool continueGreenBearIntoH1 = (continueGreenBearH1 != NULL) ? continueGreenBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   double rsiA5gLongM1 = RSIAverageHighM1(5,waveBearM1.IndexLow());
   double rsiA10gLongM1 = RSIAverageHighM1(10,waveBearM1.IndexLow());
   double rsiA5gShortM1 = RSIAverageLowM1(5,waveBullM1.IndexHigh());
   double rsiA10gShortM1 = RSIAverageLowM1(10,waveBullM1.IndexHigh());

   double rsiA5LongM1 = RSIAverageHighM1(5,2);
   double rsiA20LongM1 = RSIAverageHighM1(20,2);
   double rsiA5ShortM1 = RSIAverageLowM1(5,2);
   double rsiA20ShortM1 = RSIAverageLowM1(20,2);

   double rsiWaveBullM1 = RSIBullWithSearchFirstBarM1(waveBullLengthM1 - waveBullM1.IndexHigh() + 1,waveBullM1.IndexHigh());
   double rsiWaveBearM1 = RSIBearWithSearchFirstBarM1(waveBearLengthM1 - waveBearM1.IndexLow() + 1,waveBearM1.IndexLow());

   double rsiBullShortM1 = RSILowM1(100,waveBullM1.IndexHigh());
   double rsiBearLongM1 = RSIHighM1(100,waveBearM1.IndexLow());

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0-1
   Create(0);
   GetLastTest1()._leftLong = waveBullLengthH1;
   GetLastTest1()._leftShort = waveBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //0-1
   Create(0);
   GetLastTest1()._leftLong = waveBearLengthH1;
   GetLastTest1()._leftShort = waveBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //2
   Create(0);
   GetLastTest1()._leftLong = blueBearLengthH1;
   GetLastTest1()._leftShort = blueBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //2
   Create(0);
   GetLastTest1()._leftLong = continueGreenBullLengthH1;
   GetLastTest1()._leftShort = continueGreenBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //2
   Create(0);
   GetLastTest1()._leftLong = continueGreenBearLengthH1;
   GetLastTest1()._leftShort = continueGreenBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //2
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._leftShort = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_120H1.Lower(10);
   GetLastTest1()._leftShort = BB_120H1.Upper(10) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //9
   Create();
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //3
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //4
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(300,waveBearLengthM1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(300,waveBullLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //4
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,waveBearLengthM1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,waveBullLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 600;


   //19
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(waveBearLengthM1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(waveBullLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 80;

   //5
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //5
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //7
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(100);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 80;

   //17
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //18
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //8
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 4000;


   //62
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(100) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;


   //53
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(100) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;


   //113
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(500) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //112
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(300) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //89
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - BB_120H1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

//// BB H4 D1

   //5
   Create();
   GetLastTest1()._leftLong = iLow(_Symbol,PERIOD_D1,0) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - iHigh(_Symbol,PERIOD_D1,0);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //55
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1500;
   GetLastTest1()._finish = 1500;

   //5
   Create();
   GetLastTest1()._leftLong = iLow(_Symbol,PERIOD_D1,0) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - iHigh(_Symbol,PERIOD_D1,0);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //54
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1500;
   GetLastTest1()._finish = 1500;

//// bb_120 + 240

   //23
   Create();
   GetLastTest1()._leftLong = MA_240M1.MA(1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - MA_240M1.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //25
   Create(3);
   GetLastTest1()._leftLong = bb_120M1.Lower(waveBearLengthM1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - bb_120M1.Upper(waveBullLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 5000;

   //29
   Create();
   GetLastTest1()._leftLong = bb_120M1.Delta(1);
   GetLastTest1()._leftShort = bb_120M1.Delta(1) ;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 3000;

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120M1.Upper(1) - bb_120M1.Upper(5);
   GetLastTest1()._leftShort = bb_120M1.Lower(5) - bb_120M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120M1.Lower(5) - bb_120M1.Lower(1);
   GetLastTest1()._leftShort = bb_120M1.Upper(1) - bb_120M1.Upper(5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120M1.Lower(10) - bb_120M1.Lower(1);
   GetLastTest1()._leftShort = bb_120M1.Upper(1) - bb_120M1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //34
   Create(4);
   GetLastTest1()._leftLong = bb_120M1.Middle(10) - bb_120M1.Middle(1);
   GetLastTest1()._leftShort = bb_120M1.Middle(1) - bb_120M1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120M1.CountBarsOverMA(50);
   GetLastTest1()._leftShort = bb_120M1.CountBarsUnderMA(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 50;

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120M1.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120M1.CountBarsUnderMA(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120M1.CountBarsOverMA(200);
   GetLastTest1()._leftShort = bb_120M1.CountBarsUnderMA(200);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

/// M5

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1200;

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

// M1

//   //66-67
//   Create();
//   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
//   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
//   GetLastTest1()._sign = SIGN_LESS;
//   GetLastTest1()._right = FUN_POINT_ATR;
//   GetLastTest1()._start = 100;
//   GetLastTest1()._finish = 300;
//
//   //66-67
//   Create();
//   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
//   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_POINT_ATR;
//   GetLastTest1()._start = 500;
//   GetLastTest1()._finish = 1500;
//
//   //75
//   Create();
//   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
//   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1); 
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_POINT_ATR;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 400;
//
//   //75
//   Create();
//   GetLastTest1()._leftLong = Bar(1).Close() - BB_120_M1.Upper(1);
//   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar(1).Close(); 
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_POINT_ATR;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 200;

// Levels

   //36
   Create(7);
   GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;

   //37
   Create(7);
   GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - BB_120H1.Lower(1));
   GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - BB_120H1.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;

   //38
   Create(7);
   GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - NormalizeDouble(iLow(_Symbol,PERIOD_D1,0),2));
   GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - NormalizeDouble(iHigh(_Symbol,PERIOD_D1,0),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;

   //37
   Create(7);
   GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - bb_120_M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - bb_120_M5.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 200;

   ////25
   //Create(7);
   //GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - BB_120_M1.Upper(1));
   //GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - BB_120_M1.Lower(1)); 
   //GetLastTest1()._sign = SIGN_LESS;
   //GetLastTest1()._right = FUN_POINT_ATR;
   //GetLastTest1()._start = 20;
   //GetLastTest1()._finish = 200;

/// ATR + SAW + MAXVOL

   //19
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / _Point;
   GetLastTest1()._leftShort = ATR(1) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;


   //20
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //43
   Create(9);
   GetLastTest1()._leftLong = SawM1(100,1);
   GetLastTest1()._leftShort = SawM1(100,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //45
   Create(9);
   GetLastTest1()._leftLong = SawM1(300,1);
   GetLastTest1()._leftShort = SawM1(300,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //46
   Create(10);
   GetLastTest1()._leftLong = SawM1(500,1);
   GetLastTest1()._leftShort = SawM1(500,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 20;

   //47
   Create(10);
   GetLastTest1()._leftLong = SawM1(1000,1);
   GetLastTest1()._leftShort = SawM1(1000,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 40;

   //53
   Create(11);
   GetLastTest1()._leftLong = KK(200,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //48
   Create(11);
   GetLastTest1()._leftLong = KK(100,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //49
   Create(11);
   GetLastTest1()._leftLong = KK(50,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //50
   Create(11);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //57
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(400);
   GetLastTest1()._leftShort = maxVolM15(400);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

   //27
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(600);
   GetLastTest1()._leftShort = maxVolM15(600);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

   //57
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(200);
   GetLastTest1()._leftShort = maxVolM15(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 3000;

   //58
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 2500;

   //59
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(40);
   GetLastTest1()._leftShort = maxVolM15(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //60
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //57
   Create(13);
   GetLastTest1()._leftLong = maxVolM1(400);
   GetLastTest1()._leftShort = maxVolM1(400);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

   //27
   Create(13);
   GetLastTest1()._leftLong = maxVolM1(600);
   GetLastTest1()._leftShort = maxVolM1(600);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

   //57
   Create(14);
   GetLastTest1()._leftLong = maxVolM1(200);
   GetLastTest1()._leftShort = maxVolM1(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 3000;

   //58
   Create(14);
   GetLastTest1()._leftLong = maxVolM1(100);
   GetLastTest1()._leftShort = maxVolM1(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 2500;

   //59
   Create(14);
   GetLastTest1()._leftLong = maxVolM1(40);
   GetLastTest1()._leftShort = maxVolM1(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //60
   Create(14);
   GetLastTest1()._leftLong = maxVolM1(20);
   GetLastTest1()._leftShort = maxVolM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

/// RSI
// RSI LONG

   //65
   Create(15);
   GetLastTest1()._leftLong = rsiWaveBearM1;
   GetLastTest1()._leftShort = rsiWaveBullM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   Create(15);
   GetLastTest1()._leftLong = rsiBearLongM1;
   GetLastTest1()._leftShort = rsiBullShortM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   Create(15);
   GetLastTest1()._leftLong = (greenBearM1 != NULL) ? RSIBearWithSearchFirstBarM1(Bars(_Symbol,PERIOD_M1,greenBearM1.dtPenetraition,TimeCurrent()) - waveBearM1.IndexLow(), waveBearM1.IndexLow()): INT_MAX;
   GetLastTest1()._leftShort = (greenBullM1 != NULL) ? RSIBullWithSearchFirstBarM1(Bars(_Symbol,PERIOD_M1,greenBullM1.dtPenetraition,TimeCurrent()) - waveBullM1.IndexHigh(), waveBullM1.IndexHigh()): INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchBBHighM1(2);
   GetLastTest1()._leftShort = RSITouchBBLowM1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA120HighM1(2);
   GetLastTest1()._leftShort = RSITouchMA120LowM1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA240HighM1(2);
   GetLastTest1()._leftShort = RSITouchMA240LowM1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCandM1(50,2);
   GetLastTest1()._leftShort = HowManyBearCandM1(50,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 40;

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCandM1(20,2);
   GetLastTest1()._leftShort = HowManyBearCandM1(20,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 20;

//// RSI SMALL

   //72
   Create(17);
   GetLastTest1()._leftLong = HowManyCandNonStopM1(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStopM1(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA5gLongM1;
   GetLastTest1()._leftShort = rsiA5gShortM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 20;

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA10gLongM1;
   GetLastTest1()._leftShort = rsiA10gShortM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA20LongM1;
   GetLastTest1()._leftShort = rsiA20ShortM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;

//// BAR

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear());

   //103
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() + Bar_M1(2).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() + Bar_M1(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;

   //47
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeLow();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeLow();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;

   //36
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //88
   Create(18);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeLow() + Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow() + Bar_M1(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //83
   Create(19);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(3).BodySize() + Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(3).BodySize() + Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //83
   Create(19);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //84
   Create(19);
   GetLastTest1()._leftLong = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;

  //85
   Create(19);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + Bar_M1(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;

   //86
   Create(19);
   GetLastTest1()._leftLong = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + Bar_M1(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + Bar_M1(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;

   //86
   Create(19);
   GetLastTest1()._leftLong = K12BearM1(10);
   GetLastTest1()._leftShort = K12BullM1(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //86
   Create(19);
   GetLastTest1()._leftLong = K12BearM1(20);
   GetLastTest1()._leftShort = K12BullM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

///// Length

   //87
   Create();
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //88
   Create(20);
   GetLastTest1()._leftLong = waveBearM1.TotalGreenDays();
   GetLastTest1()._leftShort = waveBullM1.TotalGreenDays();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //88
   Create(20);
   GetLastTest1()._leftLong = (lastMagentaBearM1 != NULL) ? lastMagentaBearM1.GetNumbersBeginningGreenDay() : INT_MAX;
   GetLastTest1()._leftShort = (lastMagentaBullM1 != NULL) ? lastMagentaBullM1.GetNumbersBeginningGreenDay() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //90
   Create();
   GetLastTest1()._leftLong = waveBearM1.NewZIndex();
   GetLastTest1()._leftShort = waveBullM1.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //91
   Create();
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //92
   Create(20);
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   Create();
   GetLastTest1()._leftLong = (greenBearM1 != NULL) ? greenBearM1.H1() : INT_MAX;
   GetLastTest1()._leftShort = (greenBullM1 != NULL) ? greenBullM1.H1() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //174
   Create(20);
   GetLastTest1()._leftLong = (waveBearM1 != NULL) ? ((waveBearM1.GetArrayMagenta().Total() > 0) ? waveBearM1.GetArrayMagenta().At(waveBearM1.GetArrayMagenta().Total() - 1).Height() : INT_MAX) : INT_MAX;
   GetLastTest1()._leftShort = (waveBullM1 != NULL) ? ((waveBullM1.GetArrayMagenta().Total() > 0) ? waveBullM1.GetArrayMagenta().At(waveBullM1.GetArrayMagenta().Total() - 1).Height() : INT_MAX) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;

   //175
   Create();
   GetLastTest1()._leftLong = Bar_M1(1).Close() - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 500;

   //176
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //177
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 11;

   // 0- 177

}


void CGreenM1BaseFilters::CreateAndAdd_P2()
{

}
