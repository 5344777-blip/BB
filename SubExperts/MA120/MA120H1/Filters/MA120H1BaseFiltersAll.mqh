#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CMA120H1BaseFilters:public COptObj_BaseFilterAll
{
   public: CMA120H1BaseFilters(){};

   protected: void CreateAndAdd_P1(); 
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CMA120H1BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABull*arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CArea* blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CArrayMABear*arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CArea* blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);

   int blueBullLength = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLength = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int waveBullLength = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLength = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool blueBullInto = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearInto = (blueBearH1 != NULL) ? blueBearH1.Into() : false;

   double rsiA5gLong = RSIAverageHigh(5,blueBullLength);
   double rsiA10gLong = RSIAverageHigh(10,blueBullLength);
   double rsiA20gLong = RSIAverageHigh(20,blueBullLength);
   double rsiA20Long = RSIAverageHigh(20,2);

   double rsiA5gShort = RSIAverageLow(5,blueBearLength);
   double rsiA10gShort = RSIAverageLow(10,blueBearLength);
   double rsiA20gShort = RSIAverageLow(20,blueBearLength);
   double rsiA20Short = RSIAverageLow(20,2);

   double rsiA10Long = RSIAverageHigh(10,blueBullLength);
   double rsiA10Short = RSIAverageLow(10,blueBearLength);

   double rsiWaveBull = RSIBullWithSearchFirstBar(waveBullLength - waveBullH1.IndexHigh() + 1,waveBullH1.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBar(waveBearLength - waveBearH1.IndexLow() + 1,waveBearH1.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBar(waveBullH1.IndexHigh() - blueBullLength + 1,blueBullLength);
   double rsiBullLong = RSILow(200,waveBullH1.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBar(waveBearH1.IndexLow() - blueBearLength + 1,blueBearLength);
   double rsiBearShort = RSIHigh(200,waveBearH1.IndexLow());


   double deltabbmax = 0;
   for(int i = 1; i < 200; i++)
   {
      deltabbmax = MathMax(BB_120H1.Upper(i) - BB_120H1.Lower(i),deltabbmax);
   }

   double deltaMAPenetrationLong = INT_MIN;
   for(int i=1;i <= blueBullLength;i++)
   {
      deltaMAPenetrationLong = MathMax(deltaMAPenetrationLong,BB_120H1.Middle(i) - Bar(i).Low());
   }

   double deltaMAPenetrationShort = INT_MIN;
   for(int i=1;i <= blueBearLength;i++)
   {
      deltaMAPenetrationShort = MathMax(deltaMAPenetrationShort,Bar(i).High() - BB_120H1.Middle(i));
   }

   double totalBlueSpecialBearH1 = 0;
   double totalBlueSpecialBullH1 = 0;

   for(int i=0; i <= arrayBlueBearH1.Total() - 1;i++)
   {
      if(arrayBlueBearH1.At(i).IsSpecial())
         totalBlueSpecialBearH1 = totalBlueSpecialBearH1 + 1;
   }
   for(int i=0; i <= arrayBlueBullH1.Total() - 1;i++)
   {
      if(arrayBlueBullH1.At(i).IsSpecial())
         totalBlueSpecialBullH1 = totalBlueSpecialBullH1 + 1;
   }
   
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// BBH4+D1

   //0
   Create();
   GetLastTest1()._leftLong = BB_120H4.Delta(1);
   GetLastTest1()._leftShort = BB_120H4.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 6000;

   //1
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //2
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Upper(1) - BB_120H4.Upper(10);
   GetLastTest1()._leftShort = BB_120H4.Lower(10) - BB_120H4.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Lower(1) - BB_120H4.Lower(10);
   GetLastTest1()._leftShort = BB_120H4.Upper(10) - BB_120H4.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //4
   Create();
   GetLastTest1()._leftLong = BB_120H4.Upper(blueBullLength) - BB_120H1.Middle(blueBullLength);
   GetLastTest1()._leftShort = BB_120H1.Middle(blueBearLength) -  BB_120H4.Lower(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 6000;

   //5
   Create(25);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderMiddle(1000,blueBullLength);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverMiddle(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //6
   Create(25);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverMA(400,blueBullLength);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderMA(400,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //7
   Create(25);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderMiddle(1000,waveBullLength);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverMiddle(1000,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(arrayBlueBullH1.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBearH1.Total() == 1);

   //8
   Create(25);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverMiddle(waveBullLength);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderMiddle(waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //9
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderLower(1000);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverUpper(1000);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //10
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderLower(200);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverUpper(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //11
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverUpper(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //12
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverUpper(1000);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderLower(1000);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //13
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverUpper(200);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderLower(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //14
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderLower(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //15
   Create();
   GetLastTest1()._leftLong = BB_120H4.Upper(1) - BB_120H4.Lower(1);
   GetLastTest1()._leftShort = BB_120H4.Upper(1) - BB_120H4.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 6000;

   //16
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Upper(1) - BB_120H4.Upper(100);
   GetLastTest1()._leftShort = BB_120H4.Lower(100) - BB_120H4.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 2000;

   //17
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Middle(100) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //18
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Middle(500) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //19
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Middle(300) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //20
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

//// BBD1

   //21
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_120H1.Middle(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //22
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

//// BB_120H1

   //23
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(waveBullLength) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Lower(waveBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //24
   Create(20);
   GetLastTest1()._leftLong = BB_120H1.Middle(blueBullLength) - BB_120H1.Upper(waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.Lower(waveBearLength) - BB_120H1.Middle(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 6000;

   //25
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1) / deltabbmax;
   GetLastTest1()._leftShort = BB_120H1.Delta(1) / deltabbmax;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 0.5;

   //26
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationLong;
   GetLastTest1()._leftShort = deltaMAPenetrationShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //27
   Create(3);
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 4000;

   //28
   Create(3);
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1700;
   GetLastFilter().AddLogicCondLong(waveBullH1.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearH1.NewZIndex() >= 3);

   //29
   Create(3);
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1700;
   GetLastFilter().AddLogicCondLong(waveBullH1.ZIndex() >= 2);
   GetLastFilter().AddLogicCondShort(waveBearH1.ZIndex() >= 2);

   //30
   Create(4);
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_120H1.Lower(10);
   GetLastTest1()._leftShort = BB_120H1.Upper(10) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //31
   Create(4);
   GetLastTest1()._leftLong = BB_120H1.MA(1) - BB_120H1.MA(10);
   GetLastTest1()._leftShort = BB_120H1.MA(10) - BB_120H1.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //32
   Create(4);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMA(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMA(200);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

/// M5-M15

   //33
   Create();
   GetLastTest1()._leftLong = bb_120M15.Upper(1) - bb_120M15.Lower(1);
   GetLastTest1()._leftShort = bb_120M15.Upper(1) - bb_120M15.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 2000;

   //34
   Create();
   GetLastTest1()._leftShort = bb_120M15.Lower(10) - bb_120M15.Lower(1);
   GetLastTest1()._leftLong = bb_120M15.Upper(1) - bb_120M15.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //35
   Create();
   GetLastTest1()._leftLong = bb_120M15.Middle(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120M15.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1500;

   //36
   Create();
   GetLastTest1()._leftLong = bb_120M15.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120M15.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //37
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Upper(1) - bb_120_M5.Lower(1);
   GetLastTest1()._leftShort = bb_120_M5.Upper(1) - bb_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1200;

   //38
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //39
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

// M1

   //40
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //41
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1500;

   //42
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //43
   Create();
   GetLastTest1()._leftLong = Bar(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

// Levels

   //44
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Middle(1) - BB_120H4.Middle(1));
   GetLastTest1()._leftShort = MathAbs(BB_120H1.Middle(1) - BB_120H4.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 400;

   //45
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Middle(1) - BB_120H4.Lower(1));
   GetLastTest1()._leftShort = MathAbs(BB_120H1.Middle(1) - BB_120H4.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 400;

   //46
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Middle(1) - NormalizeDouble(BB_120H1.Middle(1),2));
   GetLastTest1()._leftShort = MathAbs(BB_120H1.Middle(1) - NormalizeDouble(BB_120H1.Middle(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 400;

   //47
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Middle(1) - bb_120_M5.Lower(1));
   GetLastTest1()._leftShort = MathAbs(BB_120H1.Middle(1) - bb_120_M5.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 200;

   //48
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar(1).Close() - BB_120_M1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar(1).Close() - BB_120_M1.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

/// ATR + SAW + MAXVOL

   //49
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / _Point;
   GetLastTest1()._leftShort = ATR(1) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //50
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //51
   Create(6);
   GetLastTest1()._leftLong = Saw(100,1);
   GetLastTest1()._leftShort = Saw(100,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //52
   Create(6);
   GetLastTest1()._leftLong = Saw(300,1);
   GetLastTest1()._leftShort = Saw(300,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //53
   Create(7);
   GetLastTest1()._leftLong = Saw(500,1);
   GetLastTest1()._leftShort = Saw(500,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 20;

   //54
   Create(7);
   GetLastTest1()._leftLong = Saw(1000,1);
   GetLastTest1()._leftShort = Saw(1000,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 40;

   //55
   Create(8);
   GetLastTest1()._leftLong = KK(200,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //56
   Create(8);
   GetLastTest1()._leftLong = KK(100,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //57
   Create(9);
   GetLastTest1()._leftLong = KK(50,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //58
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //59
   Create(11);
   GetLastTest1()._leftLong = maxVolM15(600);
   GetLastTest1()._leftShort = maxVolM15(600);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;
   GetLastFilter().AddLogicCondLong(BB_120H4.CountBarsOverMiddle(500) < BB_120H4.CountBarsUnderMiddle(500));
   GetLastFilter().AddLogicCondShort(BB_120H4.CountBarsOverMiddle(500) > BB_120H4.CountBarsUnderMiddle(500));

   //60
   Create(11);
   GetLastTest1()._leftLong = maxVolM15(200);
   GetLastTest1()._leftShort = maxVolM15(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1300;
   GetLastTest1()._finish = 2000;

   //61
   Create(11);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1500;

   //62
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(40);
   GetLastTest1()._leftShort = maxVolM15(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //63
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //64
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(20,blueBullLength);
   GetLastTest1()._leftShort = maxVolM15(20,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(blueBullLength <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLength <= 4);

/// RSI
// RSI LONG

   //65
   Create(12);
   GetLastTest1()._leftLong = rsiWaveBull;
   GetLastTest1()._leftShort = rsiWaveBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 4;

   //66
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //67
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //68
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //69
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHigh(2);
   GetLastTest1()._leftShort = RSITouchBBLow(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;

   //70
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHighH1(2);
   GetLastTest1()._leftShort = RSITouchBBLowH1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //71
   Create(14);
   GetLastTest1()._leftLong = HowManyBullCand(100,2);
   GetLastTest1()._leftShort = HowManyBearCand(100,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //72
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCand(100,blueBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(100,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //73
   Create(14);
   GetLastTest1()._leftLong = RSIHigh(25,2);
   GetLastTest1()._leftShort = RSILow(25,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.6;
   GetLastTest1()._finish = 5;

// RSI SMALL

   //74
   Create(15);
   GetLastTest1()._leftLong = HowManyCandNonStop(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStop(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(Bar(2).IsBear());
   GetLastFilter().AddLogicCondShort(Bar(2).IsBull());

   //75
   Create(15);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;
   GetLastFilter().AddLogicCondLong(blueBullLength <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLength <= 4);

   //76
   Create(15);
   GetLastTest1()._leftLong = rsiA20gLong;
   GetLastTest1()._leftShort = rsiA20gShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;
   GetLastFilter().AddLogicCondLong(blueBullLength <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLength <= 4);

   //77
   Create(15);
   GetLastTest1()._leftLong = rsiA20Long;
   GetLastTest1()._leftShort = rsiA20Short;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;

   //78
   Create(15);
   GetLastTest1()._leftLong = rsiA5gLong;
   GetLastTest1()._leftShort = rsiA5gShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //79
   Create(15);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(blueBullInto && blueBullLength <= 4);
   GetLastFilter().AddLogicCondShort(blueBearInto && blueBearLength <= 4);
   
   //80
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,80);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,80);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //81
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,40,blueBullLength) - blueBullLength;
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,40,blueBearLength) - blueBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //82
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,40);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

// BAR

   //83
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //84
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && !(Bar(2).IsBull() && Bar(3).IsBull()));
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && !(Bar(2).IsBear() && Bar(3).IsBear()));

   //85
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && Bar(2).IsBull() && !Bar(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && Bar(2).IsBear()&& !Bar(3).IsBear());

   //86
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && Bar(2).IsBull() && Bar(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && Bar(2).IsBear()&& Bar(3).IsBear());

   //87
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //88
   Create(17);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //89
   Create(17);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //90
   Create(17);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //91
   Create(17);
   GetLastTest1()._leftLong = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //92
   Create(18);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(blueBullInto && Bar(3).IsBear() && Bar(2).IsBull() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(blueBearInto && Bar(3).IsBull() && Bar(2).IsBear() && Bar(1).IsBear());

   //93
   Create(18);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(blueBullInto && Bar(4).IsBear() && Bar(3).IsBear() && Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(blueBearInto && Bar(4).IsBull() && Bar(3).IsBull() && Bar(1).IsBear() && Bar(2).IsBear());

   //94
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(2).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(blueBullInto && Bar(4).IsBear() && Bar(3).IsBear() && Bar(2).IsBear() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(blueBearInto && Bar(4).IsBull() &&  Bar(3).IsBull() && Bar(2).IsBull() && Bar(1).IsBear());

   //95
   Create(18);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + Bar(5).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(blueBullInto && Bar(5).IsBear() && Bar(4).IsBear() && Bar(3).IsBear() && Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(blueBearInto && Bar(5).IsBull() && Bar(4).IsBull() && Bar(3).IsBull() && Bar(1).IsBear() && Bar(2).IsBear());

   //96
   Create(18);
   GetLastTest1()._leftLong = K12Bear(10);
   GetLastTest1()._leftShort = K12Bull(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //97
   Create(18);
   GetLastTest1()._leftLong = K12Bear(20);
   GetLastTest1()._leftShort = K12Bull(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //98
   Create(18);
   GetLastTest1()._leftLong = K12Bear(50);
   GetLastTest1()._leftShort = K12Bull(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

/// Length

   //99
   Create();
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 50;

   //100
   Create(19);
   GetLastTest1()._leftLong = arrayBlueBullH1.Total();
   GetLastTest1()._leftShort = arrayBlueBearH1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //101
   Create(19);
   GetLastTest1()._leftLong = totalBlueSpecialBullH1;
   GetLastTest1()._leftShort = totalBlueSpecialBearH1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //102
   Create();
   GetLastTest1()._leftLong = waveBullH1.NewZIndex();
   GetLastTest1()._leftShort = waveBearH1.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //103
   Create();
   GetLastTest1()._leftLong = waveBullH1.ZIndex();
   GetLastTest1()._leftShort = waveBearH1.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //104
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 200;

   //105
   Create(20);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;

   //106
   Create(20);
   GetLastTest1()._leftLong = waveBullH1.Height();
   GetLastTest1()._leftShort = waveBearH1.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 7000;

   //107
   Create();
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(30);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //108
   Create(20);
   GetLastTest1()._leftLong = BB_120H1.Middle(blueBullLength) - BB_120H1.Upper(waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.Lower(waveBearLength) - BB_120H1.Middle(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 6000;

   //109
   Create();
   GetLastTest1()._leftLong = waveBullH1.GetArrayMagenta().Total() > 0 ? waveBullH1.GetArrayMagenta().At(waveBullH1.GetArrayMagenta().Total() - 1).Height() : 0;
   GetLastTest1()._leftShort = waveBearH1.GetArrayMagenta().Total() > 0 ? waveBearH1.GetArrayMagenta().At(waveBearH1.GetArrayMagenta().Total() - 1).Height() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;

   //110
   Create(21);
   GetLastTest1()._leftLong = Bar(1).High() - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - Bar(1).Low();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1000;

   //111
   Create(21);
   GetLastTest1()._leftLong = Bar(1).Close() - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - Bar(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 600;

   //112
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBullH1.IndexHigh()) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) -  iLow(_Symbol,PERIOD_M15,waveBearH1.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;

   //113
   Create();
   GetLastTest1()._leftLong = arrayBlueBullH1.Total() > 1 ? (BB_120H1.Middle(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayBlueBullH1.At(arrayBlueBullH1.Total() - 2).Start())) - BB_120H1.Middle(1)) : INT_MIN;
   GetLastTest1()._leftShort = arrayBlueBearH1.Total() > 1 ? (BB_120H1.Middle(1) - BB_120H1.Middle(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayBlueBearH1.At(arrayBlueBearH1.Total() - 2).Start()))) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -800;
   GetLastTest1()._finish = 800;

   //114
   Create();
   GetLastTest1()._leftLong = arrayBlueBullH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayBlueBullH1.At(arrayBlueBullH1.Total() - 2).Special(),TimeCurrent()) : INT_MAX;
   GetLastTest1()._leftShort = arrayBlueBearH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayBlueBearH1.At(arrayBlueBearH1.Total() - 2).Special(),TimeCurrent()): INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //115
   Create();
   GetLastTest1()._leftLong = arrayBlueBullH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayBlueBullH1.At(arrayBlueBullH1.Total() - 2).Finish(),TimeCurrent()) : INT_MAX;
   GetLastTest1()._leftShort = arrayBlueBearH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayBlueBearH1.At(arrayBlueBearH1.Total() - 2).Finish(),TimeCurrent()): INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //116
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   for(int i = 0; i < ExtArrInd.Arr_cci_H1().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_H1().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker_H1().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_H1().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum_H1().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_H1().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi_H1().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_H1().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi_H1().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_H1().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr_H1().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_H1().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower_H1().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_H1().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower_H1().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_H1().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

 int y = TotalFilter();
 int u = 0;
//0-167
}
