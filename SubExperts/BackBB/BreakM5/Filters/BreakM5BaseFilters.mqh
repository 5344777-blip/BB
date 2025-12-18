#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakM5BaseFilters:public COptObj_BaseFilter
{
   public: CBreakM5BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBreakM5BaseFilters::CBreakM5BaseFilters()
{
   _minWeightForGroup = -10;
   _maxWeightForGroup = 10;
}


void CBreakM5BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_360M5 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_1440_M5();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();

   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);
   
   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CArrayAquaBull *arrayAquaBullM15 = waveBullM15.GetArrayAqua();
   CAquaBull* aquaBullM15 = arrayAquaBullM15.At(arrayAquaBullM15.Total() - 1);
   CArrayAquaBear *arrayAquaBearM15 = waveBearM15.GetArrayAqua();
   CAquaBear* aquaBearM15 = arrayAquaBearM15.At(arrayAquaBearM15.Total() - 1);

   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
   
   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;

   int aquaBullLengthM15 = (aquaBullM15 != NULL) ? aquaBullM15.Length() : 0;
   int aquaBearLengthM15 = (aquaBearM15 != NULL) ? aquaBearM15.Length() : 0;
   int waveBullLengthM15 = (waveBullM15 != NULL) ? waveBullM15.Length() : 0;
   int waveBearLengthM15 = (waveBearM15 != NULL) ? waveBearM15.Length() : 0;

   bool aquaBullIntoM15 = (aquaBullM15 != NULL) ? aquaBullM15.Into() : false;
   bool aquaBearIntoM15 = (aquaBearM15 != NULL) ? aquaBearM15.Into() : false;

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

   double saw100 = SawM5(100,1);
   double saw300 = SawM5(300,1);
   double saw500 = SawM5(500,1);
   double saw1000 = SawM5(1000,1);

   double KK200 = KK(200,1,PERIOD_M5);
   double KK100 = KK(100,1,PERIOD_M5);
   double KK50 = KK(50,1,PERIOD_M5);
   double KK20 = KK(20,1,PERIOD_M5);
   
   double minUpper_P = INT_MAX;
   double maxLower_P = INT_MIN;
   for(int i = 1; i <= purple.Length() + 2; i++)
   {
      minUpper_P = MathMin(bb_120_M5.Upper(i),minUpper_P);
      maxLower_P = MathMax(bb_120_M5.Lower(i),maxLower_P);
   }

   double maxLower100 = INT_MAX;
   double minUpper100 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      minUpper100 = MathMin(bb_120_M5.Upper(i),minUpper100);
      maxLower100 = MathMax(bb_120_M5.Lower(i),maxLower100);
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
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - minUpper_P;
   GetLastTest1()._leftShort = maxLower_P - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //3
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM15 && arrayAquaBullM15.Total() <= 3 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM15 && arrayAquaBearM15.Total() <= 3 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //4
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15 && arrayAquaBearM15.Total() <= 3 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15 && arrayAquaBullM15.Total() <= 3 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

//// BB 360

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_360M5.CountBarsUnderMiddle(1000);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_360M5.CountBarsUnderMiddle(500);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.Middle(10) - BB_360M5.Middle(1);
   GetLastTest1()._leftShort = BB_360M5.Middle(1) - BB_360M5.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //8
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.Lower(10) - BB_360M5.Lower(1);
   GetLastTest1()._leftShort = BB_360M5.Upper(1) - BB_360M5.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //9
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.Upper(10) - BB_360M5.Upper(1);
   GetLastTest1()._leftShort = BB_360M5.Lower(1) - BB_360M5.Lower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //10
   Create();
   GetLastTest1()._leftLong = BB_360M5.Delta(1);
   GetLastTest1()._leftShort = BB_360M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;

   //11
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.Middle(100) - BB_360M5.Middle(1);
   GetLastTest1()._leftShort = BB_360M5.Middle(1) - BB_360M5.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;

   //12
   Create(0);
   GetLastTest1()._leftLong = BB_360M5.Middle(300) - BB_360M5.Middle(1);
   GetLastTest1()._leftShort = BB_360M5.Middle(1) - BB_360M5.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //13
   Create();
   GetLastTest1()._leftLong = BB_360M5.Upper(1) - minUpper_P;
   GetLastTest1()._leftShort = maxLower_P - BB_360M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //14
   Create();
   GetLastTest1()._leftLong = minUpper_P - BB_360M5.Middle(1);
   GetLastTest1()._leftShort = BB_360M5.Middle(1) - maxLower_P;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

//// BB_H4-D1

   //15
   Create();
   GetLastTest1()._leftLong = minUpper_P - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - maxLower_P;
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
   GetLastTest1()._leftLong = minUpper_P - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - maxLower_P;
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

//// bb_120_M5

   //19
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Upper(1) - bb_120_M5.Upper(20);
   GetLastTest1()._leftShort = bb_120_M5.Lower(20) - bb_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //21
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Upper(1) - bb_120_M5.Upper(50);
   GetLastTest1()._leftShort = bb_120_M5.Lower(50) - bb_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //22
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - bb_120_M5.Middle(10);
   GetLastTest1()._leftShort = bb_120_M5.Middle(10) - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //23
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - bb_120_M5.Middle(100);
   GetLastTest1()._leftShort = bb_120_M5.Middle(100) - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //24
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Middle(1) - bb_120_M5.Middle(400);
   GetLastTest1()._leftShort = bb_120_M5.Middle(400) - bb_120_M5.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //25
   Create(28);
   GetLastTest1()._leftLong = bb_120_M5.Middle(200) - bb_120_M5.Middle(1);
   GetLastTest1()._leftShort = bb_120_M5.Middle(1) - bb_120_M5.Middle(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //26
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(200);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //27
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(500);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //28
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(1) - MA_240_M5.MA(1)) / bb_120_M5.Delta(purple.Length());
   GetLastTest1()._leftShort = (MA_240_M5.MA(1) - bb_120_M5.Lower(1)) / bb_120_M5.Delta(purple.Length());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -1;
   GetLastTest1()._finish = 1;

   //29
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(10);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //30
   Create(4);
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(30);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //31
   Create(5);
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderLower(30);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverUpper(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //32
   Create(6);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._leftShort = bb_120_M5.Lower(1) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 1000;

   //33
   Create(10);
   GetLastTest1()._leftLong = bb_120_M5.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120_M5.IndexTouchUpperBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

//// M5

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
   GetLastTest1()._leftLong = minUpper_P - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - maxLower_P;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;


//// LEVELS

   //36
   Create(8);
   GetLastTest1()._leftLong = bb_120_M5.MA(1) - MA_240_M5.MA(1);
   GetLastTest1()._leftShort = MA_240_M5.MA(1) - bb_120_M5.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //37
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper_P - BB_360M5.Upper(1));
   GetLastTest1()._leftShort = MathAbs(maxLower_P - BB_360M5.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //38
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper_P - BB_360M5.Middle(1));
   GetLastTest1()._leftShort = MathAbs(maxLower_P - BB_360M5.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //40
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Upper(1) - minUpper_P);
   GetLastTest1()._leftShort = MathAbs(maxLower_P - BB_120H1.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

///// ATR + SAW + MAXVOL

   //41
   Create(10);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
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
   GetLastTest1()._leftLong = maxVolM5(20);
   GetLastTest1()._leftShort = maxVolM5(20);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //51
   Create(15);
   GetLastTest1()._leftLong = maxVolM5(50);
   GetLastTest1()._leftShort = maxVolM5(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //52
   Create(15);
   GetLastTest1()._leftLong = maxVolM5(100);
   GetLastTest1()._leftShort = maxVolM5(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 2000;

///// RSI

   //53
   Create(17);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBarM5(waveBear.IndexLow(),1);
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBarM5(waveBull.IndexHigh(),1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //54
   Create(17);
   GetLastTest1()._leftLong =  RSITouchBBLowM5(1);
   GetLastTest1()._leftShort = RSITouchBBHighM5(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //55
   Create(17);
   GetLastTest1()._leftLong = RSITouchMA240LowM5(1);
   GetLastTest1()._leftShort = RSITouchMA240HighM5(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //56
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM5(20,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(20,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //57
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM5(10,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(10,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //58
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLowM5(5,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(5,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //59
   Create(18);
   GetLastTest1()._leftLong = HowManyCandNonStopM5(8);
   GetLastTest1()._leftShort = HowManyCandNonStopM5(8);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

///// BARS

   //60
   Create(19);
   GetLastTest1()._leftLong = Bar_M5(1).Close() - Bar_M5(1).Open();
   GetLastTest1()._leftShort = Bar_M5(1).Open() - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 700;

   //61
   Create(20);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //62
   Create(20);
   GetLastTest1()._leftLong = (Bar_M5(1).Close() - Bar_M5(1).Open()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M5(1).Close() - Bar_M5(1).Open()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //63
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_D1,0) - Bar_M5(1).High()) / (MathAbs(Bar_M5(1).Close() - bb_120_M5.Upper(1)) < DBL_EPSILON ? DBL_EPSILON : Bar_M5(1).Close() - bb_120_M5.Upper(1));
   GetLastTest1()._leftShort = (Bar_M5(1).Low() - iLow(_Symbol,PERIOD_D1,0)) / (MathAbs(bb_120_M5.Lower(1) - Bar_M5(1).Close()) < DBL_EPSILON ? DBL_EPSILON : bb_120_M5.Lower(1) - Bar_M5(1).Close());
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


   //65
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
   GetLastTest1()._leftLong = MA_240_M5.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240_M5.IndexTouchBottom();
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
   GetLastTest1()._leftLong = aquaBullIntoM15 ? Bars(_Symbol,PERIOD_M5,aquaBullStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._leftShort = aquaBearIntoM15 ? Bars(_Symbol,PERIOD_M5,aquaBearStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //72
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM5(200,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM5(200,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //73
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM5(400,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM5(400,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //75
   Create(17);
   GetLastTest1()._leftLong = waveBearIntoM15 ? iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,500,waveBearM15.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBearM15.IndexLow()) : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? iHigh(_Symbol,PERIOD_M5,waveBullM15.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,500,waveBullM15.IndexHigh())) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //76
   Create(17);
   GetLastTest1()._leftLong = waveBearIntoM15 ? iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,1000,waveBearM15.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBearM15.IndexLow()) : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? iHigh(_Symbol,PERIOD_M5,waveBullM15.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,1000,waveBullM15.IndexHigh())) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;
   
   //77
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,200,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow()) : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,200,waveBull.IndexHigh())) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //77
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow()) : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,400,waveBull.IndexHigh())) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //77
   Create(17);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //77
   Create(17);
   GetLastTest1()._leftLong = purple.Length();
   GetLastTest1()._leftShort = purple.Length();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;
   
   //77
   Create(17);
   GetLastTest1()._leftLong = waveBullInto ? waveBull.Height() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.Height() : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

  ///MQL
   for(int i = 0; i < ExtArrInd.Arr_cci_M5().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_M5().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker_M5().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_M5().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum_M5().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_M5().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi_M5().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_M5().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi_M5().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_M5().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr_M5().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_M5().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower_M5().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_M5().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower_M5().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_M5().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

   //115
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Middle(1) > BB_360M5.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) < BB_360M5.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //?
   Create();
   GetLastTest1()._leftLong = MA_240_M5.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240_M5.IndexTouchBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;

   //?
   Create();
   GetLastTest1()._leftLong = bb_120_M5.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120_M5.IndexTouchUpperBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
}