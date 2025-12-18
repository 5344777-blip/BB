#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"

class CGreenM30BaseFilters:public COptObj_BaseFilter
{
   public: CGreenM30BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2();

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CGreenM30BaseFilters::CGreenM30BaseFilters()
{
   _minWeightForGroup = -6;
   _maxWeightForGroup = 6;
}


void CGreenM30BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M30();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();//???
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM30;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM30;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CGreenDayBearAdvanced *GreenM30Bear = waveBear.GetGreenDay(waveBear.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *GreenM30Bull = waveBull.GetGreenDay(waveBull.TotalGreenDays() - 1);

   CMagentaBull* lastMagentaBull = waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBear = waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   double rsiA5gLong = RSIAverageHigh(5,waveBear.IndexLow());
   double rsiA10gLong = RSIAverageHigh(10,waveBear.IndexLow());
   double rsiA5gShort = RSIAverageLow(5,waveBull.IndexHigh());
   double rsiA10gShort = RSIAverageLow(10,waveBull.IndexHigh());

   double rsiA5Long = RSIAverageHigh(5,2);
   double rsiA20Long = RSIAverageHigh(20,2);
   double rsiA5Short = RSIAverageLow(5,2);
   double rsiA20Short = RSIAverageLow(20,2);

   double rsiWaveBull = RSIBullWithSearchFirstBar(waveBullLength - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBar(waveBearLength - waveBear.IndexLow() + 1,waveBear.IndexLow());

   double rsiBullShort = RSILow(100,waveBull.IndexHigh());
   double rsiBearLong = RSIHigh(100,waveBear.IndexLow());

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
   GetLastFilter().AddLogicCondLong(waveBullIntoH1);
   GetLastFilter().AddLogicCondShort(waveBearIntoH1);

   //0-1
   Create(0);
   GetLastTest1()._leftLong = waveBearLengthH1;
   GetLastTest1()._leftShort = waveBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1);

   //2
   Create(0);
   GetLastTest1()._leftLong = blueBearLengthH1;
   GetLastTest1()._leftShort = blueBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && arrayBlueBearH1.Total() <= 4 && blueBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && arrayBlueBullH1.Total() <= 4 && blueBullIntoH1);

   //2
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   RevertSign();

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._leftShort = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   RevertSign();

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_120H1.Lower(10);
   GetLastTest1()._leftShort = BB_120H1.Upper(10) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   RevertSign();

   //9
   Create();
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;
   RevertSign();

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
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(300,waveBearLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(300,waveBullLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //4
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,waveBearLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,waveBullLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 600;

   //19
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(waveBearLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(waveBullLength);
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
   RevertSign();

   //62
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(100) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //53
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(100) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;
   RevertSign();

   //113
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(500) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //112
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(300) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //89
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - BB_120H1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;
   RevertSign();

//// BB H4 D1

   //5
   Create();
   GetLastTest1()._leftLong = iLow(_Symbol,PERIOD_D1,0) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - iHigh(_Symbol,PERIOD_D1,0);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;
   RevertSign();

   //55
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1500;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //5
   Create();
   GetLastTest1()._leftLong = iLow(_Symbol,PERIOD_D1,0) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - iHigh(_Symbol,PERIOD_D1,0);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;
   RevertSign();

   //54
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1500;
   GetLastTest1()._finish = 1500;
   RevertSign();

//// bb_120 + 240

   //23
   Create();
   GetLastTest1()._leftLong = MA_240.MA(1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - MA_240.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //25
   Create(3);
   GetLastTest1()._leftLong = bb_120.Lower(waveBearLength) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - bb_120.Upper(waveBullLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 5000;
   RevertSign();

   //29
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1) ;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(5);
   GetLastTest1()._leftShort = bb_120.Lower(5) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(5) - bb_120.Lower(1);
   GetLastTest1()._leftShort = bb_120.Upper(1) - bb_120.Upper(5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;
   RevertSign();

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(10) - bb_120.Lower(1);
   GetLastTest1()._leftShort = bb_120.Upper(1) - bb_120.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;
   RevertSign();

   //34
   Create(4);
   GetLastTest1()._leftLong = bb_120.Middle(10) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - bb_120.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;
   RevertSign();

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(50);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 50;
   RevertSign();

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   RevertSign();

   //35
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(200);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(200);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   RevertSign();

/// M5

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1200;
   RevertSign();

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;
   RevertSign();

   //27
   Create(6);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

// M1

   //66-67
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //66-67
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1500;

   //75
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //75
   Create();
   GetLastTest1()._leftLong = Bar(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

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

   //25
   Create(7);
   GetLastTest1()._leftLong = MathAbs(iLow(_Symbol,PERIOD_D1,0) - BB_120_M1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(iHigh(_Symbol,PERIOD_D1,0) - BB_120_M1.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

/// ATR + SAW + MAXVOL

   //19
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / _Point;
   GetLastTest1()._leftShort = ATR(1) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;
   RevertSign();

   //20
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;
   RevertSign();

   //43
   Create(9);
   GetLastTest1()._leftLong = Saw(100,1);
   GetLastTest1()._leftShort = Saw(100,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;
   RevertSign();

   //45
   Create(9);
   GetLastTest1()._leftLong = Saw(300,1);
   GetLastTest1()._leftShort = Saw(300,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;
   RevertSign();

   //46
   Create(10);
   GetLastTest1()._leftLong = Saw(500,1);
   GetLastTest1()._leftShort = Saw(500,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 20;
   RevertSign();

   //47
   Create(10);
   GetLastTest1()._leftLong = Saw(1000,1);
   GetLastTest1()._leftShort = Saw(1000,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 40;
   RevertSign();

   //53
   Create(11);
   GetLastTest1()._leftLong = KK(200,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //48
   Create(11);
   GetLastTest1()._leftLong = KK(100,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //49
   Create(11);
   GetLastTest1()._leftLong = KK(50,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //50
   Create(11);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;
   RevertSign();

   //57
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(400);
   GetLastTest1()._leftShort = maxVolM15(400);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;
   RevertSign();

   //27
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(600);
   GetLastTest1()._leftShort = maxVolM15(600);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;
   RevertSign();

   //57
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(200);
   GetLastTest1()._leftShort = maxVolM15(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //58
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 2500;
   RevertSign();

   //59
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(40);
   GetLastTest1()._leftShort = maxVolM15(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //60
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;
   RevertSign();

/// RSI
// RSI LONG

   //65
   Create(15);
   GetLastTest1()._leftLong = rsiWaveBear;
   GetLastTest1()._leftShort = rsiWaveBull;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   Create(15);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   Create(15);
   GetLastTest1()._leftLong = (GreenM30Bear != NULL) ? RSIBearWithSearchFirstBar(Bars(_Symbol,PERIOD_M15,GreenM30Bear.dtPenetraition,TimeCurrent()) - waveBear.IndexLow(), waveBear.IndexLow()): INT_MAX;
   GetLastTest1()._leftShort = (GreenM30Bull != NULL) ? RSIBullWithSearchFirstBar(Bars(_Symbol,PERIOD_M15,GreenM30Bull.dtPenetraition,TimeCurrent()) - waveBull.IndexHigh(), waveBull.IndexHigh()): INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;
   RevertSign();

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchBBHigh(2);
   GetLastTest1()._leftShort = RSITouchBBLow(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;
   RevertSign();

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA120High(2);
   GetLastTest1()._leftShort = RSITouchMA120Low(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //68
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA240High(2);
   GetLastTest1()._leftShort = RSITouchMA240Low(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCand(50,2);
   GetLastTest1()._leftShort = HowManyBearCand(50,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 40;
   RevertSign();

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCand(20,2);
   GetLastTest1()._leftShort = HowManyBearCand(20,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 20;
   RevertSign();

//// RSI SMALL

   //72
   Create(17);
   GetLastTest1()._leftLong = HowManyCandNonStop(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStop(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(Bar(2).IsBear());
   GetLastFilter().AddLogicCondShort(Bar(2).IsBull());

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA5gLong;
   GetLastTest1()._leftShort = rsiA5gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 20;
   RevertSign();

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;
   RevertSign();

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA20Long;
   GetLastTest1()._leftShort = rsiA20Short;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;
   RevertSign();

//// BAR

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear());
   RevertSign();

   //103
   Create(18);
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && Bar(2).IsBear());

   //47
   Create(18);
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar(1).ShadeLow();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(!Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(!Bar(1).IsBear());

   //82
   Create(18);
   GetLastTest1()._leftLong = Bar(1).ShadeLow();
   GetLastTest1()._leftShort = Bar(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;

   //36
   Create(18);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //88
   Create(18);
   GetLastTest1()._leftLong = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //83
   Create(19);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(3).IsBear() && Bar(2).IsBear() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(3).IsBull() && Bar(2).IsBull() && Bar(1).IsBear());
   RevertSign();

   //83
   Create(19);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(2).IsBear() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(2).IsBull() && Bar(1).IsBear());
   RevertSign();

   //84
   Create(19);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(4).IsBear() && Bar(3).IsBear() && Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(4).IsBull() && Bar(3).IsBull() && Bar(1).IsBear() && Bar(2).IsBear());
   RevertSign();

  //85
   Create(19);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(4).IsBear() && Bar(3).IsBear() && Bar(2).IsBear() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(4).IsBull() &&  Bar(3).IsBull() && Bar(2).IsBull() && Bar(1).IsBear());
   RevertSign();

   //86
   Create(19);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(5).IsBear() && Bar(4).IsBear() && Bar(3).IsBear() && Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(5).IsBull() && Bar(4).IsBull() && Bar(3).IsBull() && Bar(1).IsBear() && Bar(2).IsBear());
   RevertSign();

   //86
   Create(19);
   GetLastTest1()._leftLong = K12Bear(10);
   GetLastTest1()._leftShort = K12Bull(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   RevertSign();

   //86
   Create(19);
   GetLastTest1()._leftLong = K12Bear(20);
   GetLastTest1()._leftShort = K12Bull(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   RevertSign();

///// Length

   //87
   Create();
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //88
   Create(20);
   GetLastTest1()._leftLong = waveBear.TotalGreenDays();
   GetLastTest1()._leftShort = waveBull.TotalGreenDays();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //88
   Create(20);
   GetLastTest1()._leftLong = (lastMagentaBear != NULL) ? lastMagentaBear.GetNumbersBeginningGreenDay() : INT_MAX;
   GetLastTest1()._leftShort = (lastMagentaBull != NULL) ? lastMagentaBull.GetNumbersBeginningGreenDay() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //90
   Create();
   GetLastTest1()._leftLong = waveBear.NewZIndex();
   GetLastTest1()._leftShort = waveBull.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //91
   Create();
   GetLastTest1()._leftLong = waveBearLength;
   GetLastTest1()._leftShort = waveBullLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //92
   Create(20);
   GetLastTest1()._leftLong = waveBearLength;
   GetLastTest1()._leftShort = waveBullLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   Create();
   GetLastTest1()._leftLong = (GreenM30Bear != NULL) ? GreenM30Bear.H1() : INT_MAX;
   GetLastTest1()._leftShort = (GreenM30Bull != NULL) ? GreenM30Bull.H1() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //174
   Create(20);
   GetLastTest1()._leftLong = (waveBear != NULL) ? ((waveBear.GetArrayMagenta().Total() > 0) ? waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).Height() : INT_MAX) : INT_MAX;
   GetLastTest1()._leftShort = (waveBull != NULL) ? ((waveBull.GetArrayMagenta().Total() > 0) ? waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).Height() : INT_MAX) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;
   GetLastFilter().AddLogicCondLong(waveBear.GetArrayMagenta().Total() > 0);
   GetLastFilter().AddLogicCondShort(waveBull.GetArrayMagenta().Total() > 0);
   RevertSign();

   //175
   Create();
   GetLastTest1()._leftLong = Bar(1).Close() - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - Bar(1).Close();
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
   RevertSign();

   //177
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 11;
   RevertSign();

   // 0- 177

}


void CGreenM30BaseFilters::CreateAndAdd_P2()
{

}
