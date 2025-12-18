#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CMA120M5BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CMA120M5BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


void CMA120M5BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240_M5 = ExtExpert.GetMA_240_M5();

   CArrayRed *arrayWaveBullM5 = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBullM5 = arrayWaveBullM5.At(arrayWaveBullM5.Total() - 1);
   CArrayRed *arrayWaveBearM5 = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBearM5 = arrayWaveBearM5.At(arrayWaveBearM5.Total() - 1);

   CArrayMABull *arrayBlueBullM5 = waveBullM5.GetArrayBlue();
   CMABull *blueBullM5 = arrayBlueBullM5.At(arrayBlueBullM5.Total() - 1);
   CArrayMABear *arrayBlueBearM5 = waveBearM5.GetArrayBlue();
   CMABear *blueBearM5 = arrayBlueBearM5.At(arrayBlueBearM5.Total() - 1);

   CArrayMABull *arrayGoldBullM5 = waveBullM5.GetArrayGold();
   CMABull *goldBullM5 = arrayGoldBullM5.At(arrayGoldBullM5.Total() - 1);
   CArrayMABear *arrayGoldBearM5 = waveBearM5.GetArrayGold();
   CMABear *goldBearM5 = arrayGoldBearM5.At(arrayGoldBearM5.Total() - 1);

   CGreenDayBull *lastGreenBullM5 = waveBullM5.TotalGreenDays() > 0 ? waveBullM5.GetGreenDay(waveBullM5.TotalGreenDays() - 1) : NULL;
   CGreenDayBear *lastGreenBearM5 = waveBearM5.TotalGreenDays() > 0 ? waveBearM5.GetGreenDay(waveBearM5.TotalGreenDays() - 1) : NULL;

   CArrayAquaBull *arrayAquaBullM5 = waveBullM5.GetArrayAqua();
   CAquaBull* aquaBullM5 = arrayAquaBullM5.At(arrayAquaBullM5.Total() - 1);
   CArrayAquaBear *arrayAquaBearM5 = waveBearM5.GetArrayAqua();
   CAquaBear* aquaBearM5 = arrayAquaBearM5.At(arrayAquaBearM5.Total() - 1);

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

   int waveBullLengthM5 = (waveBullM5 != NULL) ? waveBullM5.Length() : 0;
   int waveBearLengthM5 = (waveBearM5 != NULL) ? waveBearM5.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int aquaBullLengthM5 = (aquaBullM5 != NULL) ? aquaBullM5.Length() : 0;
   int aquaBearLengthM5 = (aquaBearM5 != NULL) ? aquaBearM5.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;
   int blueBullLengthM5  = (blueBullM5 != NULL) ? blueBullM5.Length() : 0;
   int blueBearLengthM5 = (blueBearM5 != NULL) ? blueBearM5.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   bool aquaBullIntoM5 = (aquaBullM5 != NULL) ? aquaBullM5.Into() : false;
   bool aquaBearIntoM5 = (aquaBearM5 != NULL) ? aquaBearM5.Into() : false;
   bool blueBullIntoM5 = (blueBullM5 != NULL) ? blueBullM5.Into() : false;
   bool blueBearIntoM5 = (blueBearM5 != NULL) ? blueBearM5.Into() : false;
   bool waveBullIntoM5 = (waveBullM5 != NULL) ? waveBullM5.Into() : false;
   bool waveBearIntoM5 = (waveBearM5 != NULL) ? waveBearM5.Into() : false;

   bool lastGreenBullIsStartM5 = (lastGreenBullM5 != NULL) ? lastGreenBullM5.isStart : false;
   bool lastGreenBearIsStartM5 = (lastGreenBearM5 != NULL) ? lastGreenBearM5.isStart : false;
   bool lastGreenBullIsFinishM5 = (lastGreenBullM5 != NULL) ? lastGreenBullM5.isFinish : false;
   bool lastGreenBearIsFinishM5 = (lastGreenBearM5 != NULL) ? lastGreenBearM5.isFinish : false;

   double rsiBullLongM5 = RSILowM5(100,waveBullM5.IndexHigh());
   double rsiBearLongM5 = RSIBearWithSearchFirstBarM5(waveBullM5.IndexHigh() - blueBullLengthM5  + 1,blueBullLengthM5);

   double rsiBearShortM5 = RSIHighM5(100,waveBearM5.IndexLow());
   double rsiBullShortM5 = RSIBullWithSearchFirstBarM5(waveBearM5.IndexLow() - blueBearLengthM5 + 1,blueBearLengthM5);
   
   double rsiA5LongM5 = RSIAverageHighM5(5,2);
   double rsiA10LongM5 = RSIAverageHighM5(10,2);
   double rsiA5ShortM5 = RSIAverageLowM5(5,2);
   double rsiA10ShortM5 = RSIAverageLowM5(10,2);

   double rsiA10gLongM5 = RSIAverageHighM5(10,blueBullLengthM5);
   double rsiA10gShortM5 = RSIAverageLowM5(10,blueBearLengthM5);
   double rsiA20gLongM5 = RSIAverageHighM5(20,blueBullLengthM5);
   double rsiA20gShortM5 = RSIAverageLowM5(20,blueBearLengthM5);

   double rsiTouchBBblueBullM5 = RSITouchBBHighM5(blueBullLengthM5);
   double rsiTouchBBblueBearM5 = RSITouchBBLowM5(blueBearLengthM5);

   double totalBlueSpecialBullM5 = 0;
   double totalBlueSpecialBearM5 = 0;
   for(int i = 0; i <= arrayBlueBullM5.Total() - 1; i++)
   {
      if(arrayBlueBullM5.At(i).IsSpecial())
         totalBlueSpecialBullM5 = totalBlueSpecialBullM5 + 1;
   }
   for(int i = 0; i <= arrayBlueBearM5.Total() - 1; i++)
   {
      if(arrayBlueBearM5.At(i).IsSpecial())
         totalBlueSpecialBearM5 = totalBlueSpecialBearM5 + 1;
   }

   double totalGoldSpecialBullM5 = 0;
   double totalGoldSpecialBearM5 = 0;
   for(int i = 0; i <= arrayGoldBullM5.Total() - 1; i++)
   {
      if(arrayGoldBullM5.At(i).IsSpecial())
         totalGoldSpecialBullM5 = totalGoldSpecialBullM5 + 1;
   }
   for(int i = 0; i <= arrayGoldBearM5.Total() - 1;i++)
   {
      if(arrayGoldBearM5.At(i).IsSpecial())
         totalGoldSpecialBearM5 = totalGoldSpecialBearM5 + 1;
   }

   double totalAquaSpecialBearM5 = 0;
   double totalAquaSpecialBullM5 = 0;
   for(int i=0; i <= arrayAquaBearM5.Total() - 1;i++)
   {
      if(arrayAquaBearM5.At(i).IsSpecial())
         totalAquaSpecialBearM5 = totalAquaSpecialBearM5 + 1;
   }
   for(int i=0; i <= arrayAquaBullM5.Total() - 1;i++)
   {
      if(arrayAquaBullM5.At(i).IsSpecial())
         totalAquaSpecialBullM5 = totalAquaSpecialBullM5 + 1;
   }

   double deltabbmax = 0;
   for(int i = 1; i < 80; i++)
   {
      deltabbmax = MathMax(BB_120_M5.Upper(i) - BB_120_M5.Lower(i),deltabbmax);
   }

   double deltaMAPenetrationBullM5 = INT_MIN;
   double deltaMAPenetrationBearM5 = INT_MIN;
   for(int i = 1; i <= blueBullLengthM5; i++)
   {
      deltaMAPenetrationBullM5 = MathMax(deltaMAPenetrationBullM5,BB_120_M5.Middle(i) - Bar_M5(i).Low());
   }
   for(int i = 1; i <= blueBearLengthM5; i++)
   {
      deltaMAPenetrationBearM5 = MathMax(deltaMAPenetrationBearM5,Bar_M5(i).High() - BB_120_M5.Middle(i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create(0);
   GetLastTest1()._leftLong = waveBullLengthM5;
   GetLastTest1()._leftShort = waveBearLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullIntoM5);
   GetLastFilter().AddLogicCondShort(waveBearIntoM5);

   //1
   Create(0);
   GetLastTest1()._leftLong = waveBearLengthM5;
   GetLastTest1()._leftShort = waveBullLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBearIntoM5);
   GetLastFilter().AddLogicCondShort(waveBullIntoM5);

   //2
   Create(0);
   GetLastTest1()._leftLong = blueBearLengthM5;
   GetLastTest1()._leftShort = blueBullLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoM5 && arrayBlueBearM5.Total() <= 4 && blueBearIntoM5);
   GetLastFilter().AddLogicCondShort(waveBullIntoM5 && arrayBlueBullM5.Total() <= 4 && blueBullIntoM5);

   //3
   Create(0);
   GetLastTest1()._leftLong = aquaBullLengthM5;
   GetLastTest1()._leftShort = aquaBearLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(waveBullIntoM5 && arrayWaveBullM5.Total() <= 3 && aquaBullIntoM5);
   GetLastFilter().AddLogicCondShort(waveBearIntoM5 && arrayAquaBearM5.Total() <= 3 && aquaBearIntoM5);

   //4
   Create(0);
   GetLastTest1()._leftLong = aquaBearLengthM5;
   GetLastTest1()._leftShort = aquaBullLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoM5 && arrayAquaBearM5.Total() <= 3 && aquaBearIntoM5);
   GetLastFilter().AddLogicCondShort(waveBullIntoM5 && arrayAquaBullM5.Total() <= 3 && aquaBullIntoM5);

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
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,blueBullLengthH1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,blueBearLengthH1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,blueBullLengthH1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,blueBearLengthH1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;

   //8
   Create(30);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(1000,waveBullLengthH1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(1000,waveBearLengthH1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(arrayBlueBullH1.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBearH1.Total() == 1);

   //9
   Create(30);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,waveBullLengthH1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,waveBearLengthH1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(arrayBlueBullH1.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBearH1.Total() == 1);

   //10
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(waveBullLengthH1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(waveBearLengthH1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //11
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(blueBullLengthH1) - BB_120_M5.MA(blueBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.MA(blueBearLengthM5) - BB_120H1.Lower(blueBearLengthH1);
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
   GetLastTest1()._leftLong = BB_120_M5.MA(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_120_M5.MA(1);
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
   GetLastTest1()._leftLong = BB_120_M5.MA(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120_M5.MA(1);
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
   GetLastTest1()._leftLong = BB_120_M5.Upper(1) - BB_120_M5.Lower(1);
   GetLastTest1()._leftShort = BB_120_M5.Upper(1) - BB_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1500;

   //30
   Create();
   GetLastTest1()._leftLong = BB_120_M5.MA(blueBullLengthM5) - MA_240_M5.MA(blueBullLengthM5);
   GetLastTest1()._leftShort = MA_240_M5.MA(blueBearLengthM5) - BB_120_M5.MA(blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 200;

   //31
   Create(4);
   GetLastTest1()._leftLong = BB_120_M5.Middle(1) - BB_120_M5.Middle(10);
   GetLastTest1()._leftShort = BB_120_M5.Middle(10) - BB_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //32
   Create(4);
   GetLastTest1()._leftLong = BB_120_M5.Upper(1) - BB_120_M5.Upper(10);
   GetLastTest1()._leftShort = BB_120_M5.Lower(10) - BB_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //33
   Create(4);
   GetLastTest1()._leftLong = BB_120_M5.Lower(10) - BB_120_M5.Lower(1);
   GetLastTest1()._leftShort = BB_120_M5.Upper(1) - BB_120_M5.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //34
   Create(5);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - BB_120_M5.MA(1);
   GetLastTest1()._leftShort = BB_120_M5.MA(1) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //35
   Create(5);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - BB_120_M5.MA(blueBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.MA(blueBearLengthM5) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //36
   Create(5);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,blueBullLengthM5));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,blueBullLengthM5)) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 600;

   //37
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationBullM5;
   GetLastTest1()._leftShort = deltaMAPenetrationBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //38
   Create(3);
   GetLastTest1()._leftLong = BB_120_M5.Delta(1) / (deltabbmax + DBL_EPSILON);
   GetLastTest1()._leftShort = BB_120_M5.Delta(1) / (deltabbmax + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

////// bb_120_M5-M5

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
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 400;

   //41
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar_M5(1).Close();
   GetLastTest1()._leftShort =  Bar_M5(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //42
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - BB_120_M5.MA(1);
   GetLastTest1()._leftShort = BB_120_M5.MA(1) - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //43
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Delta(1);
   GetLastTest1()._leftShort = BB_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //44
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Delta(1);
   GetLastTest1()._leftShort = BB_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1500;

   //45
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Lower(1) - Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - BB_120_M5.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //46
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).Close() - BB_120_M5.Upper(1);
   GetLastTest1()._leftShort = BB_120_M5.Lower(1) - Bar_M5(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

//////////Levels

   //47
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M5.MA(1) - NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(BB_120_M5.MA(1) - NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M5.MA(1) > NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastFilter().AddLogicCondShort(BB_120_M5.MA(1) < NormalizeDouble(BB_120_M5.MA(1),2));

   //48
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M5.MA(1) - NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(BB_120_M5.MA(1) - NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M5.MA(1) < NormalizeDouble(BB_120_M5.MA(1),2));
   GetLastFilter().AddLogicCondShort(BB_120_M5.MA(1) > NormalizeDouble(BB_120_M5.MA(1),2));

   //49
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M5.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(BB_120_M5.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M5.MA(1) - BB_120_M5.Middle(1) > PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - BB_120_M5.MA(1) > PointATR(20));

   //50
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M5.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(BB_120_M5.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M5.MA(1) - BB_120H1.Middle(1) < PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - BB_120_M5.MA(1) < PointATR(20));

   //51
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar_M5(1).Close() - bb_120_M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar_M5(1).Close() - bb_120_M5.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar_M5(1).Close() < bb_120_M5.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar_M5(1).Close() > bb_120_M5.Lower(1) - PointATR(20));

   //52
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar_M5(1).Close() - BB_120_M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar_M5(1).Close() - BB_120_M5.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar_M5(1).Close() < BB_120_M5.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar_M5(1).Close() > BB_120_M5.Lower(1) - PointATR(20));


////////SAW + ATR + KK

   //53
   Create(6);
   GetLastTest1()._leftLong = SawM5(100,blueBullLengthM5);
   GetLastTest1()._leftShort = SawM5(100,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 8;

   //54
   Create(6);
   GetLastTest1()._leftLong = SawM5(200,blueBullLengthM5);
   GetLastTest1()._leftShort = SawM5(200,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 10;

   //55
   Create(7);
   GetLastTest1()._leftLong = SawM5(500,blueBullLengthM5);
   GetLastTest1()._leftShort = SawM5(500,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 20;

   //56
   Create(7);
   GetLastTest1()._leftLong = SawM5(1000,blueBullLengthM5);
   GetLastTest1()._leftShort = SawM5(1000,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //57
   Create(8);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //58
   Create(8);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //59
   Create(8);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //60
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M5);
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
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //63
   Create(11);
   GetLastTest1()._leftLong = maxVolM5(200);
   GetLastTest1()._leftShort = maxVolM5(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1300;
   GetLastTest1()._finish = 2000;

   //64
   Create(11);
   GetLastTest1()._leftLong = maxVolM5(100);
   GetLastTest1()._leftShort = maxVolM5(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1500;

   //65
   Create(12);
   GetLastTest1()._leftLong = maxVolM5(40);
   GetLastTest1()._leftShort = maxVolM5(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(12);
   GetLastTest1()._leftLong = maxVolM5(20);
   GetLastTest1()._leftShort = maxVolM5(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //67
   Create(12);
   GetLastTest1()._leftLong = maxVolM5(10,blueBullLengthM5);
   GetLastTest1()._leftShort = maxVolM5(10,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(blueBullLengthM5  <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLengthM5 <= 4);

   //68
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,waveBullM5.IndexHigh()) - 
   iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,400,waveBullM5.IndexHigh()));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,400,waveBearM5.IndexLow())) -
   iLow(_Symbol,PERIOD_M5,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

//////   /// SAW + ATR + KK
//////   /// RSI BullM5 Long

   //69
   Create(12);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBarM5(waveBullM5.IndexHigh() - blueBullLengthM5  + 1,blueBullLengthM5);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBarM5(waveBearM5.IndexLow()  - blueBearLengthM5 + 1,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //70
   Create(13);
   GetLastTest1()._leftLong = RSILowM5(100,waveBullM5.IndexHigh());
   GetLastTest1()._leftShort = RSIHighM5(100,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //71
   Create(13);
   GetLastTest1()._leftLong = rsiBullLongM5/(rsiBearLongM5 + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShortM5/(rsiBullShortM5 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //72
   Create(12);
   GetLastTest1()._leftLong = rsiTouchBBblueBullM5;
   GetLastTest1()._leftShort = rsiTouchBBblueBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;

//////   /// RSI BullM5 Long
//////   /// RSI BearM5 Long

   //73
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCandM5(20,blueBullLengthM5);
   GetLastTest1()._leftShort = HowManyBullCandM5(20,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //74
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCandM5(30,2);
   GetLastTest1()._leftShort = HowManyBullCandM5(30,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //75
   Create(14);
   GetLastTest1()._leftLong = rsiA5LongM5;
   GetLastTest1()._leftShort = rsiA5ShortM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 20;

   //76
   Create(14);
   GetLastTest1()._leftLong = rsiA10LongM5;
   GetLastTest1()._leftShort = rsiA10ShortM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //77
   Create(14);
   GetLastTest1()._leftLong = rsiA10gLongM5;
   GetLastTest1()._leftShort = rsiA10gShortM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //78
   Create(14);
   GetLastTest1()._leftLong = rsiA20gLongM5;
   GetLastTest1()._leftShort = rsiA20gShortM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //79
   Create(12);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M5,MODE_HIGH,80,blueBullLengthM5) - blueBullLengthM5;
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M5,MODE_LOW,80,blueBearLengthM5) - blueBearLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //80
   Create(14);
   GetLastTest1()._leftLong = HowManyCandNonStopM5(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStopM5(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

///////////BARS

   //81
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).BodySize();
   GetLastTest1()._leftShort = Bar_M5(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //82
   Create(15);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize();
   GetLastTest1()._leftShort = Bar_M5(1).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M5(1).IsBull() && !(Bar_M5(2).IsBull() && Bar_M5(3).IsBull()));
   GetLastFilter().AddLogicCondShort(Bar_M5(1).IsBear() && !(Bar_M5(2).IsBear() && Bar_M5(3).IsBear()));

   //83
   Create(15);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() + Bar_M5(2).BodySize();
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() + Bar_M5(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M5(1).IsBull() && Bar_M5(2).IsBull() && !Bar_M5(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M5(1).IsBear() && Bar_M5(2).IsBear()&& !Bar_M5(3).IsBear());

   //84
   Create(15);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() + Bar_M5(2).BodySize() + Bar_M5(3).BodySize();
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() + Bar_M5(2).BodySize() + Bar_M5(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M5(1).IsBull() && Bar_M5(2).IsBull() && Bar_M5(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M5(1).IsBear() && Bar_M5(2).IsBear()&& Bar_M5(3).IsBear());

   //85
   Create(15);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() + Bar_M5(2).BodySize() + Bar_M5(3).BodySize();
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() + Bar_M5(2).BodySize() + Bar_M5(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //86
   Create(16);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //87
   Create(16);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //88
   Create(16);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //89
   Create(16);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeLow() + Bar_M5(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeLow() + Bar_M5(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //90
   Create(17);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() / (Bar_M5(2).BodySize() + Bar_M5(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() / (Bar_M5(2).BodySize() + Bar_M5(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M5(2).IsBear() && Bar_M5(3).IsBear());
   GetLastFilter().AddLogicCondShort(Bar_M5(2).IsBull() && Bar_M5(3).IsBull());

   //91
   Create(17);
   GetLastTest1()._leftLong = (Bar_M5(1).BodySize() + Bar_M5(2).BodySize()) / (Bar_M5(3).BodySize() + Bar_M5(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M5(1).BodySize() + Bar_M5(2).BodySize()) / (Bar_M5(3).BodySize() + Bar_M5(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M5(4).IsBear() && Bar_M5(3).IsBear() && Bar_M5(1).IsBull() && Bar_M5(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M5(4).IsBull() && Bar_M5(3).IsBull() && Bar_M5(1).IsBear() && Bar_M5(2).IsBear());

   //92
   Create(17);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() / (Bar_M5(2).BodySize() + Bar_M5(3).BodySize() + Bar_M5(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() / (Bar_M5(2).BodySize() + Bar_M5(3).BodySize() + Bar_M5(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M5(4).IsBear() && Bar_M5(3).IsBear() && Bar_M5(2).IsBear() && Bar_M5(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M5(4).IsBull() && Bar_M5(3).IsBull() && Bar_M5(2).IsBull() && Bar_M5(1).IsBear());

   //93
   Create(17);
   GetLastTest1()._leftLong = K12BearM5(10);
   GetLastTest1()._leftShort = K12BullM5(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //94
   Create(17);
   GetLastTest1()._leftLong = K12BearM5(20);
   GetLastTest1()._leftShort = K12BullM5(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

//////// Length

   //95
   Create(18);
   GetLastTest1()._leftLong = arrayBlueBullM5.Total();
   GetLastTest1()._leftShort = arrayBlueBearM5.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //96
   Create(18);
   GetLastTest1()._leftLong = totalBlueSpecialBullM5;
   GetLastTest1()._leftShort = totalBlueSpecialBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //97
   Create(18);
   GetLastTest1()._leftLong = totalGoldSpecialBullM5 + totalAquaSpecialBullM5;
   GetLastTest1()._leftShort = totalGoldSpecialBearM5 + totalAquaSpecialBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //98
   Create(18);
   GetLastTest1()._leftLong = totalAquaSpecialBullM5;
   GetLastTest1()._leftShort = totalAquaSpecialBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //99
   Create(18);
   GetLastTest1()._leftLong = waveBullLengthM5;
   GetLastTest1()._leftShort = waveBearLengthM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 1000;

   //100
   Create(19);
   GetLastTest1()._leftLong = blueBullLengthM5;
   GetLastTest1()._leftShort = blueBearLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 30;

   //101
   Create(18);
   GetLastTest1()._leftLong = BB_120_M5.MA(blueBullLengthM5) - BB_120_M5.Upper(waveBullLengthM5) ;
   GetLastTest1()._leftShort = BB_120_M5.Lower(waveBearLengthM5) - BB_120_M5.MA(blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 4000;

   //102
   Create(18);
   GetLastTest1()._leftLong = waveBullM5.Height();
   GetLastTest1()._leftShort = waveBearM5.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //103
   Create(19);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,waveBullM5.IndexHigh()) - BB_120_M5.Upper(waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.Lower(waveBearLengthM5) - iLow(_Symbol,PERIOD_M5,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //104
   Create(19);
   GetLastTest1()._leftLong = waveBullLengthM5 - iHighest(_Symbol,PERIOD_M5,MODE_HIGH,waveBullLengthM5);
   GetLastTest1()._leftShort = waveBearLengthM5 - iLowest(_Symbol,PERIOD_M5,MODE_LOW,waveBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 40;

   //105
   Create();
   GetLastTest1()._leftLong = BB_120_M5.CountBarsUnderMA(30);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsOverMA(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //106
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM5 && lastGreenBullIsFinishM5) ? lastGreenBullM5.H2() / (lastGreenBullM5.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM5 && lastGreenBearIsFinishM5) ? lastGreenBearM5.H2() / (lastGreenBearM5.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //107
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM5 && lastGreenBullIsFinishM5) ? lastGreenBullM5.H2() / (lastGreenBullM5.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM5 && lastGreenBearIsFinishM5) ? lastGreenBearM5.H2() / (lastGreenBearM5.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //108
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM5 && lastGreenBullIsFinishM5) ? lastGreenBullM5.H1() : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM5 && lastGreenBearIsFinishM5) ? lastGreenBearM5.H1() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //109
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM5 && lastGreenBullIsFinishM5) ? lastGreenBullM5.H1() : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM5 && lastGreenBearIsFinishM5) ? lastGreenBearM5.H1() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //110
   Create(5);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //111
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Upper(1) - Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - BB_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //112
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,waveBullM5.IndexHigh()) - Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - iLow(_Symbol,PERIOD_M5,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //113
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Upper(waveBullLengthM5) - BB_120_M5.MA(1);
   GetLastTest1()._leftShort = BB_120_M5.MA(1) - BB_120_M5.Lower(waveBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 800;

   //114
   Create();
   GetLastTest1()._leftLong = Bars(_Symbol,PERIOD_M5,(arrayBlueBullM5.Total() > 1) ? arrayBlueBullM5.At(arrayBlueBullM5.Total() - 2).Special():0,TimeCurrent());
   GetLastTest1()._leftShort = Bars(_Symbol,PERIOD_M5,(arrayBlueBearM5.Total() > 1) ? arrayBlueBearM5.At(arrayBlueBearM5.Total() - 2).Special():0,TimeCurrent());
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


//void CMA120M5BaseFilters::CreateAndAdd_P2()
//{
//
//}
