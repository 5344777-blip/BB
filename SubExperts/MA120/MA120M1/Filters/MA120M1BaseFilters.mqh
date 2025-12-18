#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CMA120M1BaseFilters:public COptObj_BaseFilter
{
   public: CMA120M1BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CMA120M1BaseFilters::CMA120M1BaseFilters()
{
   _minWeightForGroup = -6;
   _maxWeightForGroup = 6;
}


void CMA120M1BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240_M1 = ExtExpert.GetMA_240_M1();

   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);

   CArrayMABull *arrayBlueBullM1 = waveBullM1.GetArrayBlue();
   CMABull *blueBullM1 = arrayBlueBullM1.At(arrayBlueBullM1.Total() - 1);
   CArrayMABear *arrayBlueBearM1 = waveBearM1.GetArrayBlue();
   CMABear *blueBearM1 = arrayBlueBearM1.At(arrayBlueBearM1.Total() - 1);

   CArrayMABull *arrayGoldBullM1 = waveBullM1.GetArrayGold();
   CMABull *goldBullM1 = arrayGoldBullM1.At(arrayGoldBullM1.Total() - 1);
   CArrayMABear *arrayGoldBearM1 = waveBearM1.GetArrayGold();
   CMABear *goldBearM1 = arrayGoldBearM1.At(arrayGoldBearM1.Total() - 1);

   CGreenDayBull *lastGreenBullM1 = waveBullM1.TotalGreenDays() > 0 ? waveBullM1.GetGreenDay(waveBullM1.TotalGreenDays() - 1) : NULL;
   CGreenDayBear *lastGreenBearM1 = waveBearM1.TotalGreenDays() > 0 ? waveBearM1.GetGreenDay(waveBearM1.TotalGreenDays() - 1) : NULL;

   CArrayAquaBull *arrayAquaBullM1 = waveBullM1.GetArrayAqua();
   CAquaBull* aquaBullM1 = arrayAquaBullM1.At(arrayAquaBullM1.Total() - 1);
   CArrayAquaBear *arrayAquaBearM1 = waveBearM1.GetArrayAqua();
   CAquaBear* aquaBearM1 = arrayAquaBearM1.At(arrayAquaBearM1.Total() - 1);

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

   int waveBullLengthM1 = (waveBullM1 != NULL) ? waveBullM1.Length() : 0;
   int waveBearLengthM1 = (waveBearM1 != NULL) ? waveBearM1.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int aquaBullLengthM1 = (aquaBullM1 != NULL) ? aquaBullM1.Length() : 0;
   int aquaBearLengthM1 = (aquaBearM1 != NULL) ? aquaBearM1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;
   int blueBullLengthM1  = (blueBullM1 != NULL) ? blueBullM1.Length() : 0;
   int blueBearLengthM1 = (blueBearM1 != NULL) ? blueBearM1.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   bool aquaBullIntoM1 = (aquaBullM1 != NULL) ? aquaBullM1.Into() : false;
   bool aquaBearIntoM1 = (aquaBearM1 != NULL) ? aquaBearM1.Into() : false;
   bool blueBullIntoM1 = (blueBullM1 != NULL) ? blueBullM1.Into() : false;
   bool blueBearIntoM1 = (blueBearM1 != NULL) ? blueBearM1.Into() : false;
   bool waveBullIntoM1 = (waveBullM1 != NULL) ? waveBullM1.Into() : false;
   bool waveBearIntoM1 = (waveBearM1 != NULL) ? waveBearM1.Into() : false;

   bool lastGreenBullIsStartM1 = (lastGreenBullM1 != NULL) ? lastGreenBullM1.isStart : false;
   bool lastGreenBearIsStartM1 = (lastGreenBearM1 != NULL) ? lastGreenBearM1.isStart : false;
   bool lastGreenBullIsFinishM1 = (lastGreenBullM1 != NULL) ? lastGreenBullM1.isFinish : false;
   bool lastGreenBearIsFinishM1 = (lastGreenBearM1 != NULL) ? lastGreenBearM1.isFinish : false;

   double rsiBullLongM1 = RSILowM1(100,waveBullM1.IndexHigh());
   double rsiBearLongM1 = RSIBearWithSearchFirstBarM1(waveBullM1.IndexHigh() - blueBullLengthM1  + 1,blueBullLengthM1);

   double rsiBearShortM1 = RSIHighM1(100,waveBearM1.IndexLow());
   double rsiBullShortM1 = RSIBullWithSearchFirstBarM1(waveBearM1.IndexLow() - blueBearLengthM1 + 1,blueBearLengthM1);
   
   double rsiA5LongM1 = RSIAverageHighM1(5,2);
   double rsiA10LongM1 = RSIAverageHighM1(10,2);
   double rsiA5ShortM1 = RSIAverageLowM1(5,2);
   double rsiA10ShortM1 = RSIAverageLowM1(10,2);

   double rsiA10gLongM1 = RSIAverageHighM1(10,blueBullLengthM1);
   double rsiA10gShortM1 = RSIAverageLowM1(10,blueBearLengthM1);
   double rsiA20gLongM1 = RSIAverageHighM1(20,blueBullLengthM1);
   double rsiA20gShortM1 = RSIAverageLowM1(20,blueBearLengthM1);

   double rsiTouchBBblueBullM1 = RSITouchBBHighM1(blueBullLengthM1);
   double rsiTouchBBblueBearM1 = RSITouchBBLowM1(blueBearLengthM1);

   double totalBlueSpecialBullM1 = 0;
   double totalBlueSpecialBearM1 = 0;
   for(int i = 0; i <= arrayBlueBullM1.Total() - 1; i++)
   {
      if(arrayBlueBullM1.At(i).IsSpecial())
         totalBlueSpecialBullM1 = totalBlueSpecialBullM1 + 1;
   }
   for(int i = 0; i <= arrayBlueBearM1.Total() - 1; i++)
   {
      if(arrayBlueBearM1.At(i).IsSpecial())
         totalBlueSpecialBearM1 = totalBlueSpecialBearM1 + 1;
   }

   double totalGoldSpecialBullM1 = 0;
   double totalGoldSpecialBearM1 = 0;
   for(int i = 0; i <= arrayGoldBullM1.Total() - 1; i++)
   {
      if(arrayGoldBullM1.At(i).IsSpecial())
         totalGoldSpecialBullM1 = totalGoldSpecialBullM1 + 1;
   }
   for(int i = 0; i <= arrayGoldBearM1.Total() - 1;i++)
   {
      if(arrayGoldBearM1.At(i).IsSpecial())
         totalGoldSpecialBearM1 = totalGoldSpecialBearM1 + 1;
   }

   double totalAquaSpecialBearM1 = 0;
   double totalAquaSpecialBullM1 = 0;
   for(int i=0; i <= arrayAquaBearM1.Total() - 1;i++)
   {
      if(arrayAquaBearM1.At(i).IsSpecial())
         totalAquaSpecialBearM1 = totalAquaSpecialBearM1 + 1;
   }
   for(int i=0; i <= arrayAquaBullM1.Total() - 1;i++)
   {
      if(arrayAquaBullM1.At(i).IsSpecial())
         totalAquaSpecialBullM1 = totalAquaSpecialBullM1 + 1;
   }

   double deltabbmax = 0;
   for(int i = 1; i < 80; i++)
   {
      deltabbmax = MathMax(BB_120_M1.Upper(i) - BB_120_M1.Lower(i),deltabbmax);
   }

   double deltaMAPenetrationBullM1 = INT_MIN;
   double deltaMAPenetrationBearM1 = INT_MIN;
   for(int i = 1; i <= blueBullLengthM1; i++)
   {
      deltaMAPenetrationBullM1 = MathMax(deltaMAPenetrationBullM1,BB_120_M1.Middle(i) - Bar_M1(i).Low());
   }
   for(int i = 1; i <= blueBearLengthM1; i++)
   {
      deltaMAPenetrationBearM1 = MathMax(deltaMAPenetrationBearM1,Bar_M1(i).High() - BB_120_M1.Middle(i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create(0);
   GetLastTest1()._leftLong = waveBullLengthM1;
   GetLastTest1()._leftShort = waveBearLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullIntoM1);
   GetLastFilter().AddLogicCondShort(waveBearIntoM1);

   //1
   Create(0);
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBearIntoM1);
   GetLastFilter().AddLogicCondShort(waveBullIntoM1);

   //2
   Create(0);
   GetLastTest1()._leftLong = blueBearLengthM1;
   GetLastTest1()._leftShort = blueBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoM1 && arrayBlueBearM1.Total() <= 4 && blueBearIntoM1);
   GetLastFilter().AddLogicCondShort(waveBullIntoM1 && arrayBlueBullM1.Total() <= 4 && blueBullIntoM1);

   //3
   Create(0);
   GetLastTest1()._leftLong = aquaBullLengthM1;
   GetLastTest1()._leftShort = aquaBearLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(waveBullIntoM1 && arrayWaveBullM1.Total() <= 3 && aquaBullIntoM1);
   GetLastFilter().AddLogicCondShort(waveBearIntoM1 && arrayAquaBearM1.Total() <= 3 && aquaBearIntoM1);

   //4
   Create(0);
   GetLastTest1()._leftLong = aquaBearLengthM1;
   GetLastTest1()._leftShort = aquaBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoM1 && arrayAquaBearM1.Total() <= 3 && aquaBearIntoM1);
   GetLastFilter().AddLogicCondShort(waveBullIntoM1 && arrayAquaBullM1.Total() <= 3 && aquaBullIntoM1);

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
   GetLastTest1()._leftLong = BB_120H1.Upper(blueBullLengthH1) - BB_120_M1.MA(blueBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.MA(blueBearLengthM1) - BB_120H1.Lower(blueBearLengthH1);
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
   GetLastTest1()._leftLong = BB_120_M1.MA(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_120_M1.MA(1);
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
   GetLastTest1()._leftLong = BB_120_M1.MA(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120_M1.MA(1);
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
   GetLastTest1()._leftLong = BB_120_M1.Upper(1) - BB_120_M1.Lower(1);
   GetLastTest1()._leftShort = BB_120_M1.Upper(1) - BB_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1500;

   //30
   Create();
   GetLastTest1()._leftLong = BB_120_M1.MA(blueBullLengthM1) - MA_240_M1.MA(blueBullLengthM1);
   GetLastTest1()._leftShort = MA_240_M1.MA(blueBearLengthM1) - BB_120_M1.MA(blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 200;

   //31
   Create(4);
   GetLastTest1()._leftLong = BB_120_M1.Middle(1) - BB_120_M1.Middle(10);
   GetLastTest1()._leftShort = BB_120_M1.Middle(10) - BB_120_M1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //32
   Create(4);
   GetLastTest1()._leftLong = BB_120_M1.Upper(1) - BB_120_M1.Upper(10);
   GetLastTest1()._leftShort = BB_120_M1.Lower(10) - BB_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //33
   Create(4);
   GetLastTest1()._leftLong = BB_120_M1.Lower(10) - BB_120_M1.Lower(1);
   GetLastTest1()._leftShort = BB_120_M1.Upper(1) - BB_120_M1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //34
   Create(5);
   GetLastTest1()._leftLong = Bar_M1(1).Close() - BB_120_M1.MA(1);
   GetLastTest1()._leftShort = BB_120_M1.MA(1) - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //35
   Create(5);
   GetLastTest1()._leftLong = Bar_M1(1).Close() - BB_120_M1.MA(blueBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.MA(blueBearLengthM1) - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //36
   Create(5);
   GetLastTest1()._leftLong = Bar_M1(1).Close() - iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,blueBullLengthM1));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,blueBullLengthM1)) - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 600;

   //37
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationBullM1;
   GetLastTest1()._leftShort = deltaMAPenetrationBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //38
   Create(3);
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) / (deltabbmax + DBL_EPSILON);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) / (deltabbmax + DBL_EPSILON);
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
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 400;

   //41
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort =  Bar_M1(1).Close() - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1000;

   //42
   Create(2);
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - BB_120_M1.MA(1);
   GetLastTest1()._leftShort = BB_120_M1.MA(1) - bb_120_M5.Middle(1);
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
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - BB_120_M1.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //46
   Create();
   GetLastTest1()._leftLong = Bar_M1(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar_M1(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

//////////Levels

   //47
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M1.MA(1) - NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(BB_120_M1.MA(1) - NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M1.MA(1) > NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastFilter().AddLogicCondShort(BB_120_M1.MA(1) < NormalizeDouble(BB_120_M1.MA(1),2));

   //48
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M1.MA(1) - NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastTest1()._leftShort = MathAbs(BB_120_M1.MA(1) - NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M1.MA(1) < NormalizeDouble(BB_120_M1.MA(1),2));
   GetLastFilter().AddLogicCondShort(BB_120_M1.MA(1) > NormalizeDouble(BB_120_M1.MA(1),2));

   //49
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M1.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(BB_120_M1.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M1.MA(1) - BB_120_M1.Middle(1) > PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - BB_120_M1.MA(1) > PointATR(20));

   //50
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120_M1.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(BB_120_M1.MA(1) - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(BB_120_M1.MA(1) - BB_120H1.Middle(1) < PointATR(20));
   GetLastFilter().AddLogicCondShort(BB_120H1.Middle(1) - BB_120_M1.MA(1) < PointATR(20));

   //51
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar_M1(1).Close() - bb_120_M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar_M1(1).Close() - bb_120_M5.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar_M1(1).Close() < bb_120_M5.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar_M1(1).Close() > bb_120_M5.Lower(1) - PointATR(20));

   //52
   Create();
   GetLastTest1()._leftLong = MathAbs(Bar_M1(1).Close() - BB_120_M1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(Bar_M1(1).Close() - BB_120_M1.Lower(1)); 
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(Bar_M1(1).Close() < BB_120_M1.Upper(1) + PointATR(20));
   GetLastFilter().AddLogicCondShort(Bar_M1(1).Close() > BB_120_M1.Lower(1) - PointATR(20));


////////SAW + ATR + KK

   //53
   Create(6);
   GetLastTest1()._leftLong = SawM1(100,blueBullLengthM1);
   GetLastTest1()._leftShort = SawM1(100,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 8;

   //54
   Create(6);
   GetLastTest1()._leftLong = SawM1(200,blueBullLengthM1);
   GetLastTest1()._leftShort = SawM1(200,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 10;

   //55
   Create(7);
   GetLastTest1()._leftLong = SawM1(500,blueBullLengthM1);
   GetLastTest1()._leftShort = SawM1(500,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 20;

   //56
   Create(7);
   GetLastTest1()._leftLong = SawM1(1000,blueBullLengthM1);
   GetLastTest1()._leftShort = SawM1(1000,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //57
   Create(8);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //58
   Create(8);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //59
   Create(8);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //60
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M1);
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
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //63
   Create(11);
   GetLastTest1()._leftLong = maxVolM1(200);
   GetLastTest1()._leftShort = maxVolM1(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1300;
   GetLastTest1()._finish = 2000;

   //64
   Create(11);
   GetLastTest1()._leftLong = maxVolM1(100);
   GetLastTest1()._leftShort = maxVolM1(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1500;

   //65
   Create(12);
   GetLastTest1()._leftLong = maxVolM1(40);
   GetLastTest1()._leftShort = maxVolM1(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(12);
   GetLastTest1()._leftLong = maxVolM1(20);
   GetLastTest1()._leftShort = maxVolM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //67
   Create(12);
   GetLastTest1()._leftLong = maxVolM1(10,blueBullLengthM1);
   GetLastTest1()._leftShort = maxVolM1(10,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(blueBullLengthM1  <= 4);
   GetLastFilter().AddLogicCondShort(blueBearLengthM1 <= 4);

   //68
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - 
   iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,400,waveBullM1.IndexHigh()));
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,400,waveBearM1.IndexLow())) -
   iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;

//////   /// SAW + ATR + KK
//////   /// RSI BullM1 Long

   //69
   Create(12);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBarM1(waveBullM1.IndexHigh() - blueBullLengthM1  + 1,blueBullLengthM1);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBarM1(waveBearM1.IndexLow()  - blueBearLengthM1 + 1,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //70
   Create(13);
   GetLastTest1()._leftLong = RSILowM1(100,waveBullM1.IndexHigh());
   GetLastTest1()._leftShort = RSIHighM1(100,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //71
   Create(13);
   GetLastTest1()._leftLong = rsiBullLongM1/(rsiBearLongM1 + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShortM1/(rsiBullShortM1 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //72
   Create(12);
   GetLastTest1()._leftLong = rsiTouchBBblueBullM1;
   GetLastTest1()._leftShort = rsiTouchBBblueBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;

//////   /// RSI BullM1 Long
//////   /// RSI BearM1 Long

   //73
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCandM1(20,blueBullLengthM1);
   GetLastTest1()._leftShort = HowManyBullCandM1(20,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //74
   Create(12);
   GetLastTest1()._leftLong = HowManyBearCandM1(30,2);
   GetLastTest1()._leftShort = HowManyBullCandM1(30,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //75
   Create(14);
   GetLastTest1()._leftLong = rsiA5LongM1;
   GetLastTest1()._leftShort = rsiA5ShortM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 20;

   //76
   Create(14);
   GetLastTest1()._leftLong = rsiA10LongM1;
   GetLastTest1()._leftShort = rsiA10ShortM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //77
   Create(14);
   GetLastTest1()._leftLong = rsiA10gLongM1;
   GetLastTest1()._leftShort = rsiA10gShortM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //78
   Create(14);
   GetLastTest1()._leftLong = rsiA20gLongM1;
   GetLastTest1()._leftShort = rsiA20gShortM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //79
   Create(12);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M1,MODE_HIGH,80,blueBullLengthM1) - blueBullLengthM1;
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M1,MODE_LOW,80,blueBearLengthM1) - blueBearLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //80
   Create(14);
   GetLastTest1()._leftLong = HowManyCandNonStopM1(8,2);
   GetLastTest1()._leftShort = HowManyCandNonStopM1(8,2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

///////////BARS

   //81
   Create();
   GetLastTest1()._leftLong = Bar_M1(1).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //82
   Create(15);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M1(1).IsBull() && !(Bar_M1(2).IsBull() && Bar_M1(3).IsBull()));
   GetLastFilter().AddLogicCondShort(Bar_M1(1).IsBear() && !(Bar_M1(2).IsBear() && Bar_M1(3).IsBear()));

   //83
   Create(15);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() + Bar_M1(2).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() + Bar_M1(2).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M1(1).IsBull() && Bar_M1(2).IsBull() && !Bar_M1(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M1(1).IsBear() && Bar_M1(2).IsBear()&& !Bar_M1(3).IsBear());

   //84
   Create(15);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(Bar_M1(1).IsBull() && Bar_M1(2).IsBull() && Bar_M1(3).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M1(1).IsBear() && Bar_M1(2).IsBear()&& Bar_M1(3).IsBear());

   //85
   Create(15);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() + Bar_M1(2).BodySize() + Bar_M1(3).BodySize();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 200;

   //86
   Create(16);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //87
   Create(16);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //88
   Create(16);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //89
   Create(16);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeLow() + Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow() + Bar_M1(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 40;

   //90
   Create(17);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + Bar_M1(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + Bar_M1(3).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M1(2).IsBear() && Bar_M1(3).IsBear());
   GetLastFilter().AddLogicCondShort(Bar_M1(2).IsBull() && Bar_M1(3).IsBull());

   //91
   Create(17);
   GetLastTest1()._leftLong = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M1(1).BodySize() + Bar_M1(2).BodySize()) / (Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M1(4).IsBear() && Bar_M1(3).IsBear() && Bar_M1(1).IsBull() && Bar_M1(2).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M1(4).IsBull() && Bar_M1(3).IsBull() && Bar_M1(1).IsBear() && Bar_M1(2).IsBear());

   //92
   Create(17);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(2).BodySize() + Bar_M1(3).BodySize() + Bar_M1(4).BodySize() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   GetLastFilter().AddLogicCondLong(Bar_M1(4).IsBear() && Bar_M1(3).IsBear() && Bar_M1(2).IsBear() && Bar_M1(1).IsBull());
   GetLastFilter().AddLogicCondShort(Bar_M1(4).IsBull() && Bar_M1(3).IsBull() && Bar_M1(2).IsBull() && Bar_M1(1).IsBear());

   //93
   Create(17);
   GetLastTest1()._leftLong = K12BearM1(10);
   GetLastTest1()._leftShort = K12BullM1(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //94
   Create(17);
   GetLastTest1()._leftLong = K12BearM1(20);
   GetLastTest1()._leftShort = K12BullM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

//////// Length

   //95
   Create(18);
   GetLastTest1()._leftLong = arrayBlueBullM1.Total();
   GetLastTest1()._leftShort = arrayBlueBearM1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //96
   Create(18);
   GetLastTest1()._leftLong = totalBlueSpecialBullM1;
   GetLastTest1()._leftShort = totalBlueSpecialBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //97
   Create(18);
   GetLastTest1()._leftLong = totalGoldSpecialBullM1 + totalAquaSpecialBullM1;
   GetLastTest1()._leftShort = totalGoldSpecialBearM1 + totalAquaSpecialBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //98
   Create(18);
   GetLastTest1()._leftLong = totalAquaSpecialBullM1;
   GetLastTest1()._leftShort = totalAquaSpecialBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //99
   Create(18);
   GetLastTest1()._leftLong = waveBullLengthM1;
   GetLastTest1()._leftShort = waveBearLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 1000;

   //100
   Create(19);
   GetLastTest1()._leftLong = blueBullLengthM1;
   GetLastTest1()._leftShort = blueBearLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 30;

   //101
   Create(18);
   GetLastTest1()._leftLong = BB_120_M1.MA(blueBullLengthM1) - BB_120_M1.Upper(waveBullLengthM1) ;
   GetLastTest1()._leftShort = BB_120_M1.Lower(waveBearLengthM1) - BB_120_M1.MA(blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 4000;

   //102
   Create(18);
   GetLastTest1()._leftLong = waveBullM1.Height();
   GetLastTest1()._leftShort = waveBearM1.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //103
   Create(19);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - BB_120_M1.Upper(waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(waveBearLengthM1) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //104
   Create(19);
   GetLastTest1()._leftLong = waveBullLengthM1 - iHighest(_Symbol,PERIOD_M1,MODE_HIGH,waveBullLengthM1);
   GetLastTest1()._leftShort = waveBearLengthM1 - iLowest(_Symbol,PERIOD_M1,MODE_LOW,waveBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 40;

   //105
   Create();
   GetLastTest1()._leftLong = BB_120_M1.CountBarsUnderMA(30);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsOverMA(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //106
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM1 && lastGreenBullIsFinishM1) ? lastGreenBullM1.H2() / (lastGreenBullM1.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM1 && lastGreenBearIsFinishM1) ? lastGreenBearM1.H2() / (lastGreenBearM1.H1() + DBL_EPSILON) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //107
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM1 && lastGreenBullIsFinishM1) ? lastGreenBullM1.H2() / (lastGreenBullM1.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM1 && lastGreenBearIsFinishM1) ? lastGreenBearM1.H2() / (lastGreenBearM1.H1() + DBL_EPSILON) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 1.7;

   //108
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM1 && lastGreenBullIsFinishM1) ? lastGreenBullM1.H1() : 0;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM1 && lastGreenBearIsFinishM1) ? lastGreenBearM1.H1() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //109
   Create();
   GetLastTest1()._leftLong = (lastGreenBullIsStartM1 && lastGreenBullIsFinishM1) ? lastGreenBullM1.H1() : INT_MAX;
   GetLastTest1()._leftShort = (lastGreenBearIsStartM1 && lastGreenBearIsFinishM1) ? lastGreenBearM1.H1() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

   //110
   Create(5);
   GetLastTest1()._leftLong = Bar_M1(1).Close() - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //111
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Upper(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - BB_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //112
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //113
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Upper(waveBullLengthM1) - BB_120_M1.MA(1);
   GetLastTest1()._leftShort = BB_120_M1.MA(1) - BB_120_M1.Lower(waveBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 800;

   //114
   Create();
   GetLastTest1()._leftLong = Bars(_Symbol,PERIOD_M1,(arrayBlueBullM1.Total() > 1) ? arrayBlueBullM1.At(arrayBlueBullM1.Total() - 2).Special():0,TimeCurrent());
   GetLastTest1()._leftShort = Bars(_Symbol,PERIOD_M1,(arrayBlueBearM1.Total() > 1) ? arrayBlueBearM1.At(arrayBlueBearM1.Total() - 2).Special():0,TimeCurrent());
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


//void CMA120M1BaseFilters::CreateAndAdd_P2()
//{
//
//}
