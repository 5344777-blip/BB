#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CMA120BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CMA120BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


void CMA120BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CMABull *blueBull = arrayBlueBull.At(arrayBlueBull.Total() - 1);
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();
   CMABear *blueBear = arrayBlueBear.At(arrayBlueBear.Total() - 1);

   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CMABull *goldBull = arrayGoldBull.At(arrayGoldBull.Total() - 1);
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();
   CMABear *goldBear = arrayGoldBear.At(arrayGoldBear.Total() - 1);

   CGreenDayBull *lastGreenBull = waveBull.TotalGreenDays() > 0 ? waveBull.GetGreenDay(waveBull.TotalGreenDays() - 1) : NULL;
   CGreenDayBear *lastGreenBear = waveBear.TotalGreenDays() > 0 ? waveBear.GetGreenDay(waveBear.TotalGreenDays() - 1) : NULL;

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CArrayAquaBull *arrayAquaBullH1 = waveBullH1.GetArrayAqua();
   CAquaBull* aquaBullH1 = arrayAquaBullH1.At(arrayAquaBullH1.Total() - 1);
   CArrayAquaBear *arrayAquaBearH1 = waveBearH1.GetArrayAqua();
   CAquaBear* aquaBearH1 = arrayAquaBearH1.At(arrayAquaBearH1.Total() - 1);

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;
   int blueBullLength = (blueBull != NULL) ? blueBull.Length() : 0;
   int blueBearLength = (blueBear != NULL) ? blueBear.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   bool lastGreenBullIsStart = (lastGreenBull != NULL) ? lastGreenBull.isStart : false;
   bool lastGreenBearIsStart = (lastGreenBear != NULL) ? lastGreenBear.isStart : false;
   bool lastGreenBullIsFinish = (lastGreenBull != NULL) ? lastGreenBull.isFinish : false;
   bool lastGreenBearIsFinish = (lastGreenBear != NULL) ? lastGreenBear.isFinish : false;

   double rsiBullLong = RSILow(100,waveBull.IndexHigh());
   double rsiBearLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - blueBullLength + 1,blueBullLength);

   double rsiBearShort = RSIHigh(100,waveBear.IndexLow());
   double rsiBullShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - blueBearLength + 1,blueBearLength);
   
   double rsiA5Long = RSIAverageHigh(5,2);
   double rsiA10Long = RSIAverageHigh(10,2);
   double rsiA5Short = RSIAverageLow(5,2);
   double rsiA10Short = RSIAverageLow(10,2);

   double rsiA10gLong = RSIAverageHigh(10,blueBullLength);
   double rsiA10gShort = RSIAverageLow(10,blueBearLength);
   double rsiA20gLong = RSIAverageHigh(20,blueBullLength);
   double rsiA20gShort = RSIAverageLow(20,blueBearLength);

   double rsiTouchBBblueBull = RSITouchBBHigh(blueBullLength);
   double rsiTouchBBblueBear = RSITouchBBLow(blueBearLength);

   double totalBlueSpecialBull = 0;
   double totalBlueSpecialBear = 0;
   for(int i = 0; i <= arrayBlueBull.Total() - 1; i++)
   {
      if(arrayBlueBull.At(i).IsSpecial())
         totalBlueSpecialBull = totalBlueSpecialBull + 1;
   }
   for(int i = 0; i <= arrayBlueBear.Total() - 1; i++)
   {
      if(arrayBlueBear.At(i).IsSpecial())
         totalBlueSpecialBear = totalBlueSpecialBear + 1;
   }

   double totalGoldSpecialBull = 0;
   double totalGoldSpecialBear = 0;
   for(int i = 0; i <= arrayGoldBull.Total() - 1; i++)
   {
      if(arrayGoldBull.At(i).IsSpecial())
         totalGoldSpecialBull = totalGoldSpecialBull + 1;
   }
   for(int i = 0; i <= arrayGoldBear.Total() - 1;i++)
   {
      if(arrayGoldBear.At(i).IsSpecial())
         totalGoldSpecialBear = totalGoldSpecialBear + 1;
   }

   double totalAquaSpecialBear = 0;
   double totalAquaSpecialBull = 0;
   for(int i=0; i <= arrayAquaBear.Total() - 1;i++)
   {
      if(arrayAquaBear.At(i).IsSpecial())
         totalAquaSpecialBear = totalAquaSpecialBear + 1;
   }
   for(int i=0; i <= arrayAquaBull.Total() - 1;i++)
   {
      if(arrayAquaBull.At(i).IsSpecial())
         totalAquaSpecialBull = totalAquaSpecialBull + 1;
   }

   double deltabbmax = 0;
   for(int i = 1; i < 80; i++)
   {
      deltabbmax = MathMax(bb_120.Upper(i) - bb_120.Lower(i),deltabbmax);
   }

   double deltaMAPenetrationBull = INT_MIN;
   double deltaMAPenetrationBear = INT_MIN;
   for(int i = 1; i <= blueBullLength; i++)
   {
      deltaMAPenetrationBull = MathMax(deltaMAPenetrationBull,bb_120.Middle(i) - Bar(i).Low());
   }
   for(int i = 1; i <= blueBearLength; i++)
   {
      deltaMAPenetrationBear = MathMax(deltaMAPenetrationBear,Bar(i).High() - bb_120.Middle(i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create(0);
   GetLastTest1()._leftLong = waveBullLengthH1;
   GetLastTest1()._leftShort = waveBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullIntoH1);
   GetLastFilter().AddLogicCondShort(waveBearIntoH1);

   //1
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

   //3
   Create(0);
   GetLastTest1()._leftLong = aquaBullLengthH1;
   GetLastTest1()._leftShort = aquaBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(waveBullIntoH1 && arrayWaveBullH1.Total() <= 3 && aquaBullIntoH1);
   GetLastFilter().AddLogicCondShort(waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1);

   //4
   Create(0);
   GetLastTest1()._leftLong = aquaBearLengthH1;
   GetLastTest1()._leftShort = aquaBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && arrayAquaBullH1.Total() <= 3 && aquaBullIntoH1);

   //5
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 4000;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,blueBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,blueBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //8
   Create(30);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(1000,waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(1000,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(arrayBlueBull.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBear.Total() == 1);

   //9
   Create(30);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(arrayBlueBull.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBear.Total() == 1);

   //10
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //11
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(blueBullLength) - bb_120.MA(blueBullLength);
   GetLastTest1()._leftShort = bb_120.MA(blueBearLength) - BB_120H1.Lower(blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //12
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 80;

   //13
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //14
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //15
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(100);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 80;

   //16
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //17
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 300;

   //18
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.MA(10) - BB_120H1.MA(1);
   GetLastTest1()._leftShort = BB_120H1.MA(1) - BB_120H1.MA(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //19
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(10) - BB_120H1.Upper(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Lower(1) - BB_120H1.Lower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //21
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(100);
   GetLastTest1()._leftShort = BB_120H1.Lower(100) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //22
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(100) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;

   //23
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(300) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //24
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(500) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

//////////BBH1+
//// BB H4 D1

   //25
   Create();
   GetLastTest1()._leftLong = bb_120.MA(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - bb_120.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //26
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //27
   Create();
   GetLastTest1()._leftLong = bb_120.MA(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - bb_120.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //28
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

//////////bb_120

   //29
   Create(3);
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Lower(1);
   GetLastTest1()._leftShort = bb_120.Upper(1) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1500;

   //30
   Create();
   GetLastTest1()._leftLong = bb_120.MA(blueBullLength) - MA_240.MA(blueBullLength);
   GetLastTest1()._leftShort = MA_240.MA(blueBearLength) - bb_120.MA(blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 200;

   //31
   Create(4);
   GetLastTest1()._leftLong = bb_120.Middle(1) - bb_120.Middle(10);
   GetLastTest1()._leftShort = bb_120.Middle(10) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //32
   Create(4);
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(10);
   GetLastTest1()._leftShort = bb_120.Lower(10) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //33
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(10) - bb_120.Lower(1);
   GetLastTest1()._leftShort = bb_120.Upper(1) - bb_120.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //34
   Create(5);
   GetLastTest1()._leftLong = Bar(1).Close() - bb_120.MA(1);
   GetLastTest1()._leftShort = bb_120.MA(1) - Bar(1).Close();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //35
   Create(5);
   GetLastTest1()._leftLong = Bar(1).Close() - bb_120.MA(blueBullLength);
   GetLastTest1()._leftShort = bb_120.MA(blueBearLength) - Bar(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //36
   Create(5);
   GetLastTest1()._leftLong = Bar(1).Close() - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,blueBullLength));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,blueBullLength)) - Bar(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 600;

   //37
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationBull;
   GetLastTest1()._leftShort = deltaMAPenetrationBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //38
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1) / (deltabbmax + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(1) / (deltabbmax + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

////// bb_120_M5-M1

   //39
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1200;

   //40
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 400;

   //41
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //42
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - bb_120.MA(1);
   GetLastTest1()._leftShort = bb_120.MA(1) - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //43
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //44
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1500;

   //45
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //46
   Create();
   GetLastTest1()._leftLong = Bar(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

//////////Levels

   //47
   Create();
   GetLastTest1()._leftLong = MathAbs(bb_120.MA(1) - NormalizeDouble(bb_120.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(bb_120.MA(1) - NormalizeDouble(bb_120.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(bb_120.MA(1) > NormalizeDouble(bb_120.MA(1),2));
   GetLastFilter().AddLogicCondShort(bb_120.MA(1) < NormalizeDouble(bb_120.MA(1),2));

   //48
   Create();
   GetLastTest1()._leftLong = MathAbs(bb_120.MA(1) - NormalizeDouble(bb_120.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(bb_120.MA(1) - NormalizeDouble(bb_120.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(bb_120.MA(1) < NormalizeDouble(bb_120.MA(1),2));
   GetLastFilter().AddLogicCondShort(bb_120.MA(1) > NormalizeDouble(bb_120.MA(1),2));

   //49
   Create();
   GetLastTest1()._leftLong = MathAbs(bb_120.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(bb_120.MA(1) - bb_120.Middle(1) > PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - bb_120.MA(1) > PointATR(20));

   //50
   Create();
   GetLastTest1()._leftLong = MathAbs(bb_120.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(bb_120.MA(1) - BB_120H1.Middle(1) < PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - bb_120.MA(1) < PointATR(20));

   //51
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar(1).Close() - bb_120_M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar(1).Close() - bb_120_M5.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar(1).Close() < bb_120_M5.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar(1).Close() > bb_120_M5.Lower(1) - PointATR(20));

   //52
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar(1).Close() - BB_120_M1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar(1).Close() - BB_120_M1.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar(1).Close() < BB_120_M1.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar(1).Close() > BB_120_M1.Lower(1) - PointATR(20));


////////SAW + ATR + KK

   //53
   Create(6);
   GetLastTest1()._leftLong = Saw(100,blueBullLength);
   GetLastTest1()._leftShort = Saw(100,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 8;

   //54
   Create(6);
   GetLastTest1()._leftLong = Saw(200,blueBullLength);
   GetLastTest1()._leftShort = Saw(200,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 10;

   //55
   Create(7);
   GetLastTest1()._leftLong = Saw(500,blueBullLength);
   GetLastTest1()._leftShort = Saw(500,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 20;

   //56
   Create(7);
   GetLastTest1()._leftLong = Saw(1000,blueBullLength);
   GetLastTest1()._leftShort = Saw(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //57
   Create(8);
   GetLastTest1()._leftLong = KK(100,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //58
   Create(8);
   GetLastTest1()._leftLong = KK(200,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //59
   Create(8);
   GetLastTest1()._leftLong = KK(50,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //60
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //61
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / _Point;
   GetLastTest1()._leftShort = ATR(1) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //62
   Create(8);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //63
   Create(11);
   GetLastTest1()._leftLong = maxVolM15(200);
   GetLastTest1()._leftShort = maxVolM15(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1300;
   GetLastTest1()._finish = 2000;

   //64
   Create(11);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1500;

   //65
   Create(12);
   GetLastTest1()._leftLong = maxVolM15(40);
   GetLastTest1()._leftShort = maxVolM15(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(12);
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //67
   Create(12);
   GetLastTest1()._leftLong = maxVolM15(10,blueBullLength);
   GetLastTest1()._leftShort = maxVolM15(10,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(blueBullLength <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLength <= 4);

   //68
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - 
   iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh()));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) -
   iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

//////   /// SAW + ATR + KK
//////   /// RSI Bull Long

   //69
   Create(12);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - blueBullLength + 1,blueBullLength);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBear.IndexLow()  - blueBearLength + 1,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //70
   Create(13);
   GetLastTest1()._leftLong = RSILow(100,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIHigh(100,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //71
   Create(13);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //72
   Create(12);
   GetLastTest1()._leftLong = rsiTouchBBblueBull;
   GetLastTest1()._leftShort = rsiTouchBBblueBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;

//////   /// RSI Bull Long
//////   /// RSI Bear Long

   //73
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCand(20,blueBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(20,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //74
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCand(30,2);
   GetLastTest1()._leftShort = HowManyBullCand(30,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //75
   Create(14);
   GetLastTest1()._leftLong = rsiA5Long;
   GetLastTest1()._leftShort = rsiA5Short;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 20;

   //76
   Create(14);
   GetLastTest1()._leftLong = rsiA10Long;
   GetLastTest1()._leftShort = rsiA10Short;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //77
   Create(14);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //78
   Create(14);
   GetLastTest1()._leftLong = rsiA20gLong;
   GetLastTest1()._leftShort = rsiA20gShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //79
   Create(12);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,80,blueBullLength) - blueBullLength;
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,80,blueBearLength) - blueBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //80
   Create(14);
   GetLastTest1()._leftLong = HowManyCandNonStop(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStop(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

///////////BARS

   //81
   Create();
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //82
   Create(15);
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && !(Bar(2).IsBull() && Bar(3).IsBull()));
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && !(Bar(2).IsBear() && Bar(3).IsBear()));

   //83
   Create(15);
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && Bar(2).IsBull() && !Bar(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && Bar(2).IsBear()&& !Bar(3).IsBear());

   //84
   Create(15);
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar(1).IsBull() && Bar(2).IsBull() && Bar(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(1).IsBear() && Bar(2).IsBear()&& Bar(3).IsBear());

   //85
   Create(15);
   GetLastTest1()._leftLong = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize() + Bar(2).BodySize() + Bar(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //86
   Create(16);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //87
   Create(16);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //88
   Create(16);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //89
   Create(16);
   GetLastTest1()._leftLong = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow() + Bar(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //90
   Create(17);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(2).BodySize() + Bar(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(2).BodySize() + Bar(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(2).IsBear() && Bar(3).IsBear());
   GetLastFilter().AddLogicCondShort(Bar(2).IsBull() && Bar(3).IsBull());

   //91
   Create(17);
   GetLastTest1()._leftLong = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).BodySize() + Bar(2).BodySize()) / (Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(4).IsBear() && Bar(3).IsBear() && Bar(1).IsBull() && Bar(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(4).IsBull() && Bar(3).IsBull() && Bar(1).IsBear() && Bar(2).IsBear());

   //92
   Create(17);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(2).BodySize() + Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(2).BodySize() + Bar(3).BodySize() + Bar(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar(4).IsBear() && Bar(3).IsBear() && Bar(2).IsBear() && Bar(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar(4).IsBull() && Bar(3).IsBull() && Bar(2).IsBull() && Bar(1).IsBear());

   //93
   Create(17);
   GetLastTest1()._leftLong = K12Bear(10);
   GetLastTest1()._leftShort = K12Bull(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //94
   Create(17);
   GetLastTest1()._leftLong = K12Bear(20);
   GetLastTest1()._leftShort = K12Bull(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

//////// Length

   //95
   Create(18);
   GetLastTest1()._leftLong = arrayBlueBull.Total();
   GetLastTest1()._leftShort = arrayBlueBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //96
   Create(18);
   GetLastTest1()._leftLong = totalBlueSpecialBull;
   GetLastTest1()._leftShort = totalBlueSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //97
   Create(18);
   GetLastTest1()._leftLong = totalGoldSpecialBull + totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalGoldSpecialBear + totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //98
   Create(18);
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //99
   Create(18);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 1000;

   //100
   Create(19);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 30;

   //101
   Create(18);
   GetLastTest1()._leftLong = bb_120.MA(blueBullLength) - bb_120.Upper(waveBullLength) ;
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.MA(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 4000;

   //102
   Create(18);
   GetLastTest1()._leftLong = waveBull.Height();
   GetLastTest1()._leftShort = waveBear.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //103
   Create(19);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //104
   Create(19);
   GetLastTest1()._leftLong = waveBullLength - iHighest(_Symbol,PERIOD_M15,MODE_HIGH,waveBullLength);
   GetLastTest1()._leftShort = waveBearLength - iLowest(_Symbol,PERIOD_M15,MODE_LOW,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 40;

   //105
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(30);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //106
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStart && lastGreenBullIsFinish) ? lastGreenBull.H2() / (lastGreenBull.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStart && lastGreenBearIsFinish) ? lastGreenBear.H2() / (lastGreenBear.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //107
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStart && lastGreenBullIsFinish) ? lastGreenBull.H2() / (lastGreenBull.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStart && lastGreenBearIsFinish) ? lastGreenBear.H2() / (lastGreenBear.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //108
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStart && lastGreenBullIsFinish) ? lastGreenBull.H1() : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStart && lastGreenBearIsFinish) ? lastGreenBear.H1() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //109
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStart && lastGreenBullIsFinish) ? lastGreenBull.H1() : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStart && lastGreenBearIsFinish) ? lastGreenBear.H1() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //110
   Create(5);
   GetLastTest1()._leftLong = Bar(1).Close() - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - Bar(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //111
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //112
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //113
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(waveBullLength) - bb_120.MA(1);
   GetLastTest1()._leftShort = bb_120.MA(1) - bb_120.Lower(waveBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 800;

   //114
   Create();
   GetLastTest1()._leftLong = Bars(_Symbol,PERIOD_M15,(arrayBlueBull.Total() > 1) ? arrayBlueBull.At(arrayBlueBull.Total() - 2).Special():0,TimeCurrent());
   GetLastTest1()._leftShort = Bars(_Symbol,PERIOD_M15,(arrayBlueBear.Total() > 1) ? arrayBlueBear.At(arrayBlueBear.Total() - 2).Special():0,TimeCurrent());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 40;

   //115
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 22;

}