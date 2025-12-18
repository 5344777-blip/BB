#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakM1BaseFilters:public COptObj_BaseFilter
{
   public: CBreakM1BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBreakM1BaseFilters::CBreakM1BaseFilters()
{
   _minWeightForGroup = -10;
   _maxWeightForGroup = 10;
}


void CBreakM1BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA* MA_240_M1 = ExtExpert.GetMA_240_M1();
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_360M1 = ExtExpert.GetBB_360_M1();
   CCustomBB* BB_360M5 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_1440_M5();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();

   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CArrayMABear *arrayBlueBearM15 = waveBearM15.GetArrayBlue();
   CMABear*blueBearM15 = arrayBlueBearM15.At(arrayBlueBearM15.Total() - 1);
   CArrayMABull *arrayBlueBullM15 = waveBullM15.GetArrayBlue();
   CMABull *blueBullM15 = arrayBlueBullM15.At(arrayBlueBullM15.Total() - 1);

   CArrayAquaBull *arrayAquaBullM15 = waveBullM15.GetArrayAqua();
   CAquaBull* aquaBullM15 = arrayAquaBullM15.At(arrayAquaBullM15.Total() - 1);
   CArrayAquaBear *arrayAquaBearM15 = waveBearM15.GetArrayAqua();
   CAquaBear* aquaBearM15 = arrayAquaBearM15.At(arrayAquaBearM15.Total() - 1);


   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthM15 = (blueBullM15 != NULL) ? blueBullM15.Length() : 0;
   int blueBearLengthM15 = (blueBearM15 != NULL) ? blueBearM15.Length() : 0;
   int aquaBullLengthM15 = (aquaBullM15 != NULL) ? aquaBullM15.Length() : 0;
   int aquaBearLengthM15 = (aquaBearM15 != NULL) ? aquaBearM15.Length() : 0;
   int waveBullLengthM15 = (waveBullM15 != NULL) ? waveBullM15.Length() : 0;
   int waveBearLengthM15 = (waveBearM15 != NULL) ? waveBearM15.Length() : 0;

   bool aquaBullIntoM15 = (aquaBullM15 != NULL) ? aquaBullM15.Into() : false;
   bool aquaBearIntoM15 = (aquaBearM15 != NULL) ? aquaBearM15.Into() : false;
   bool blueBullIntoM15 = (blueBullM15 != NULL) ? blueBullM15.Into() : false;
   bool blueBearIntoM15 = (blueBearM15 != NULL) ? blueBearM15.Into() : false;
   bool waveBullIntoM15 = (waveBullM15 != NULL) ? waveBullM15.Into() : false;
   bool waveBearIntoM15 = (waveBearM15 != NULL) ? waveBearM15.Into() : false;
   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   datetime aquaBullStart = (aquaBull != NULL) ? aquaBull.Start() : 0;
   datetime aquaBearStart = (aquaBear != NULL) ? aquaBear.Start() : 0;

   double totalGoldSpecialBull = 0;
   double totalGoldSpecialBear = 0;
   for(int i = 0; i <= arrayGoldBull.Total() - 1; i++)
   {
      if(arrayGoldBull.At(i).IsSpecial())
         totalGoldSpecialBull++;
   }
   for(int i = 0; i <= arrayGoldBear.Total() - 1; i++)
   {
      if(arrayGoldBear.At(i).IsSpecial())
         totalGoldSpecialBear++;
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double saw100 = SawM1(100,1);
   double saw300 = SawM1(300,1);
   double saw500 = SawM1(500,1);
   double saw1000 = SawM1(1000,1);

   double KK200 = KK(200,1,PERIOD_M1);
   double KK100 = KK(100,1,PERIOD_M1);
   double KK50 = KK(50,1,PERIOD_M1);
   double KK20 = KK(20,1,PERIOD_M1);
   
   double minUpper20 = INT_MAX;
   double maxLower20 = INT_MIN;
   for(int i = 1; i <= 20; i++)
   {
      minUpper20 = MathMin(bb_120_M1.Upper(i),minUpper20);
      maxLower20 = MathMax(bb_120_M1.Lower(i),maxLower20);
   }

   double maxLower100 = INT_MAX;
   double minUpper100 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      minUpper100 = MathMin(bb_120_M1.Upper(i),minUpper100);
      maxLower100 = MathMax(bb_120_M1.Lower(i),maxLower100);
   }



   //0
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //1
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //2
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15 && arrayBlueBear.Total() <= 4 && blueBearIntoM15) ? blueBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15 && arrayBlueBull.Total() <= 4 && blueBullIntoM15) ? blueBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //3
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM15 && arrayAquaBull.Total() <= 3 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM15 && arrayAquaBear.Total() <= 3 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //4
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15 && arrayAquaBear.Total() <= 3 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15 && arrayAquaBull.Total() <= 3 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

//// BBH1

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_360M1.CountBarsUnderMiddle(1000);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_360M1.CountBarsUnderMiddle(500);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.Middle(10) - BB_360M1.Middle(1);
   GetLastTest1()._leftShort = BB_360M1.Middle(1) - BB_360M1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //8
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.Lower(10) - BB_360M1.Lower(1);
   GetLastTest1()._leftShort = BB_360M1.Upper(1) - BB_360M1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //9
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.Upper(10) - BB_360M1.Upper(1);
   GetLastTest1()._leftShort = BB_360M1.Lower(1) - BB_360M1.Lower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //10
   Create();
   GetLastTest1()._leftLong = BB_360M1.Delta(1);
   GetLastTest1()._leftShort = BB_360M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;

   //11
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.Middle(100) - BB_360M1.Middle(1);
   GetLastTest1()._leftShort = BB_360M1.Middle(1) - BB_360M1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;

   //12
   Create(0);
   GetLastTest1()._leftLong = BB_360M1.Middle(300) - BB_360M1.Middle(1);
   GetLastTest1()._leftShort = BB_360M1.Middle(1) - BB_360M1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //13
   Create();
   GetLastTest1()._leftLong = BB_360M1.Upper(1) - minUpper20;
   GetLastTest1()._leftShort = maxLower20 - BB_360M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //14
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_360M1.Middle(1);
   GetLastTest1()._leftShort = BB_360M1.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

//// BB_H4-D1

   //15
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //16
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //17
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //18
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

//// bb_120

   //19
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Delta(1);
   GetLastTest1()._leftShort = bb_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Upper(1) - bb_120_M1.Upper(20);
   GetLastTest1()._leftShort = bb_120_M1.Lower(20) - bb_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //21
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Upper(1) - bb_120_M1.Upper(50);
   GetLastTest1()._leftShort = bb_120_M1.Lower(50) - bb_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //22
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Middle(1) - bb_120_M1.Middle(10);
   GetLastTest1()._leftShort = bb_120_M1.Middle(10) - bb_120_M1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //23
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Middle(1) - bb_120_M1.Middle(100);
   GetLastTest1()._leftShort = bb_120_M1.Middle(100) - bb_120_M1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //24
   Create();
   GetLastTest1()._leftLong = bb_120_M1.Middle(1) - bb_120_M1.Middle(400);
   GetLastTest1()._leftShort = bb_120_M1.Middle(400) - bb_120_M1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //25
   Create(28);
   GetLastTest1()._leftLong = bb_120_M1.Middle(200) - bb_120_M1.Middle(1);
   GetLastTest1()._leftShort = bb_120_M1.Middle(1) - bb_120_M1.Middle(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //26
   Create();
   GetLastTest1()._leftLong = bb_120_M1.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120_M1.CountBarsUnderMA(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //27
   Create();
   GetLastTest1()._leftLong = bb_120_M1.CountBarsOverMA(300);
   GetLastTest1()._leftShort = bb_120_M1.CountBarsUnderMA(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //28
   Create();
   GetLastTest1()._leftLong = (minUpper20 - MA_240_M1.MA(10)) / bb_120_M1.Delta(10);
   GetLastTest1()._leftShort = (MA_240_M1.MA(10) - maxLower20) / bb_120_M1.Delta(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -1;
   GetLastTest1()._finish = 1;

   //29
   Create();
   GetLastTest1()._leftLong = bb_120_M1.CountBarsOverUpper(10);
   GetLastTest1()._leftShort = bb_120_M1.CountBarsUnderLower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //30
   Create(4);
   GetLastTest1()._leftLong = bb_120_M1.CountBarsOverUpper(30);
   GetLastTest1()._leftShort = bb_120_M1.CountBarsUnderLower(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //31
   Create(5);
   GetLastTest1()._leftLong = bb_120_M1.CountBarsUnderLower(30);
   GetLastTest1()._leftShort = bb_120_M1.CountBarsOverUpper(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //32
   Create(6);
   GetLastTest1()._leftLong = Bar_M1(1).Close() - minUpper20;
   GetLastTest1()._leftShort = maxLower20 - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 1000;

   //33
   Create(10);
   GetLastTest1()._leftLong = bb_120_M1.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120_M1.IndexTouchUpperBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

//// M1

   //34
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //35
   Create(7);
   GetLastTest1()._leftLong = minUpper20 - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;


//// LEVELS

   //36
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120_M1.MA(1) - MA_240_M1.MA(1));
   GetLastTest1()._leftShort = MathAbs(bb_120_M1.MA(1) - MA_240_M1.MA(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //37
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_360M1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_360M1.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //38
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_360M1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_360M1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //39
   Create();
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_120H4.Upper(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_120H4.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //40
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Upper(1) - minUpper20);
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_120H1.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

///// ATR + SAW + MAXVOL

   //41
   Create(10);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //42
   Create(11);
   GetLastTest1()._leftLong = saw1000;
   GetLastTest1()._leftShort = saw1000;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //43
   Create(11);
   GetLastTest1()._leftLong = saw500;
   GetLastTest1()._leftShort = saw500;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 20;

   //44
   Create(12);
   GetLastTest1()._leftLong = saw300;
   GetLastTest1()._leftShort = saw300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //45
   Create(12);
   GetLastTest1()._leftLong = saw100;
   GetLastTest1()._leftShort = saw100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //46
   Create(13);
   GetLastTest1()._leftLong = KK200;
   GetLastTest1()._leftShort = KK200;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //47
   Create(13);
   GetLastTest1()._leftLong = KK100;
   GetLastTest1()._leftShort = KK100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //48
   Create(13);
   GetLastTest1()._leftLong = KK50;
   GetLastTest1()._leftShort = KK50;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //49
   Create(13);
   GetLastTest1()._leftLong = KK20;
   GetLastTest1()._leftShort = KK20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //50
   Create(15);
   GetLastTest1()._leftLong = maxVolM1(20);
   GetLastTest1()._leftShort = maxVolM1(20);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //51
   Create(15);
   GetLastTest1()._leftLong = maxVolM1(50);
   GetLastTest1()._leftShort = maxVolM1(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //52
   Create(15);
   GetLastTest1()._leftLong = maxVolM1(100);
   GetLastTest1()._leftShort = maxVolM1(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 2000;

///// RSI

   //53
   Create(17);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBarM1(waveBear.IndexLow(),1);
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBarM1(waveBull.IndexHigh(),1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //54
   Create(17);
   GetLastTest1()._leftLong =  RSITouchBBLowM1(1);
   GetLastTest1()._leftShort = RSITouchBBHighM1(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //55
   Create(17);
   GetLastTest1()._leftLong = RSITouchMA240LowM1(1);
   GetLastTest1()._leftShort = RSITouchMA240HighM1(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //56
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM1(20,1);
   GetLastTest1()._leftShort = RSIAverageHighM1(20,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //57
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM1(10,1);
   GetLastTest1()._leftShort = RSIAverageHighM1(10,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //58
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM1(5,1);
   GetLastTest1()._leftShort = RSIAverageHighM1(5,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //59
   Create(18);
   GetLastTest1()._leftLong = HowManyCandNonStopM1(8);
   GetLastTest1()._leftShort = HowManyCandNonStopM1(8);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

///// BARS

   //60
   Create(19);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize();
   GetLastTest1()._leftShort = Bar_M1(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 700;

   //61
   Create(20);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //62
   Create(20);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //63
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_D1,0) - Bar_M1(1).High()) / (MathAbs(Bar_M1(1).Close() - bb_120_M1.Upper(1)) < DBL_EPSILON ? DBL_EPSILON : Bar_M1(1).Close() - bb_120_M1.Upper(1));
   GetLastTest1()._leftShort = (Bar_M1(1).Low() - iLow(_Symbol,PERIOD_D1,0)) / (MathAbs(bb_120_M1.Lower(1) - Bar_M1(1).Close()) < DBL_EPSILON ? DBL_EPSILON : bb_120_M1.Lower(1) - Bar_M1(1).Close());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2.5;

////  Length

   //64
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? waveBullLength : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? waveBearLength : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;


   //61
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? arrayAquaBull.Total() : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? arrayAquaBear.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //66
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? totalGoldSpecialBull : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? totalGoldSpecialBear : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //67
   Create(21);
   GetLastTest1()._leftLong = MA_240_M1.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240_M1.IndexTouchBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //68
   Create(26);
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //69
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //70
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //71
   Create();
   GetLastTest1()._leftLong = aquaBullIntoM15 ? Bars(_Symbol,PERIOD_M1,aquaBullStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._leftShort = aquaBearIntoM15 ? Bars(_Symbol,PERIOD_M1,aquaBearStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //72
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM1(200,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM1(200,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //73
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM1(400,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM1(400,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //74
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,200,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M1,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M1,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,200,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //75
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,400,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M1,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M1,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,400,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //76
   Create(17);
   GetLastTest1()._leftLong = waveBullInto ? iHigh(_Symbol,PERIOD_M1,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,400,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,400,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M1,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;


  ///MQL
   for(int i = 0; i < ExtArrInd.Arr_cci_M1().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_M1().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker_M1().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_M1().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum_M1().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_M1().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi_M1().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_M1().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi_M1().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_M1().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr_M1().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_M1().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower_M1().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_M1().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower_M1().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_M1().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

   //115
   Create();
   GetLastTest1()._leftLong = (bb_120_M1.Middle(1) > bb_120_M1.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) > BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (bb_120_M1.Middle(1) < bb_120_M1.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) < BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;
}