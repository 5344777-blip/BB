#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakBaseFilters:public COptObj_BaseFilter
{
   public: CBreakBaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBreakBaseFilters::CBreakBaseFilters()
{
   _minWeightForGroup = -8;
   _maxWeightForGroup = 8;
}


void CBreakBaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);
   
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

   datetime aquaBullStart = (aquaBull != NULL) ? aquaBull.Start() : 0;
   datetime aquaBearStart = (aquaBear != NULL) ? aquaBear.Start() : 0;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;
   bool aquaBullInto = (aquaBull != NULL) ? aquaBull.Into() : false;
   bool aquaBearInto = (aquaBear != NULL) ? aquaBear.Into() : false;
   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   double totalGoldSpecialBull = 0;
   double totalAquaSpecialBull = 0;
   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   for(int i = 0; i <= arrayGoldBull.Total() - 1; i++)
   {
      if(arrayGoldBull.At(i).IsSpecial())
         totalGoldSpecialBull++;
   }
   for(int i = 0; i <= arrayAquaBull.Total() - 1; i++)
   {
      if(arrayAquaBull.At(i).IsSpecial())
         totalAquaSpecialBull++;
   }

   double totalGoldSpecialBear = 0;
   double totalAquaSpecialBear = 0;
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();
   for(int i = 0; i <= arrayGoldBear.Total() - 1; i++)
   {
      if(arrayGoldBear.At(i).IsSpecial())
         totalGoldSpecialBear++;
   }
   for(int i = 0; i <= arrayAquaBear.Total() - 1; i++)
   {
      if(arrayAquaBear.At(i).IsSpecial())
         totalAquaSpecialBear++;
   }

   double saw100 = Saw(100,1);
   double saw300 = Saw(300,1);
   double saw500 = Saw(500,1);
   double saw1000 = Saw(1000,1);

   double KK200 = KK(200,1,PERIOD_M15);
   double KK100 = KK(100,1,PERIOD_M15);
   double KK50 = KK(50,1,PERIOD_M15);
   double KK20 = KK(20,1,PERIOD_M15);

   double minUpper20 = INT_MAX;
   double maxLower20 = INT_MIN;
   for(int i = 1; i <= 20; i++)
   {
      minUpper20 = MathMin(bb_120.Upper(i),minUpper20);
      maxLower20 = MathMax(bb_120.Lower(i),maxLower20);
   }

   double minUpper100 = INT_MAX;
   double maxLower100 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      minUpper100 = MathMin(bb_120.Upper(i),minUpper100);
      maxLower100 = MathMax(bb_120.Lower(i),maxLower100);
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //1
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //2
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && arrayBlueBearH1.Total() <= 4 && blueBearIntoH1) ? blueBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && arrayBlueBullH1.Total() <= 4 && blueBullIntoH1) ? blueBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //3
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoH1 && arrayAquaBullH1.Total() <= 3 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //4
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && arrayAquaBullH1.Total() <= 3 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

//// BBH1

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(500);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //8
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //9
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(10) - BB_120H1.Upper(1);
   GetLastTest1()._leftShort = BB_120H1.Lower(1) - BB_120H1.Lower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //10
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;

   //11
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(100) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;

   //12
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(300) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;

   //13
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - minUpper20;
   GetLastTest1()._leftShort = maxLower20 - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;

   //14
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

//// BB_H4-D1

   //15
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //16
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //17
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //18
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

//// bb_120

   //19
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(20);
   GetLastTest1()._leftShort = bb_120.Lower(20) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //21
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(50);
   GetLastTest1()._leftShort = bb_120.Lower(50) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //22
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(1) - bb_120.Middle(10);
   GetLastTest1()._leftShort = bb_120.Middle(10) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //23
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(1) - bb_120.Middle(100);
   GetLastTest1()._leftShort = bb_120.Middle(100) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //24
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(1) - bb_120.Middle(400);
   GetLastTest1()._leftShort = bb_120.Middle(400) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //25
   Create(28);
   GetLastTest1()._leftLong = bb_120.Middle(200) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - bb_120.Middle(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //26
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //27
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(300);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //28
   Create();
   GetLastTest1()._leftLong = (minUpper20 - MA_240.MA(10)) / bb_120.Delta(10);
   GetLastTest1()._leftShort = (MA_240.MA(10) - maxLower20) / bb_120.Delta(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -1;
   GetLastTest1()._finish = 1;

   //29
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(10);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //30
   Create(4);
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(30);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //31
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(30);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(30);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //32
   Create(6);
   GetLastTest1()._leftLong = Bar(1).Close() - minUpper20;
   GetLastTest1()._leftShort = maxLower20 - Bar(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 1000;

   //33
   Create(10);
   GetLastTest1()._leftLong = bb_120.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120.IndexTouchUpperBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

//// M5

   //34
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //35
   Create(7);
   GetLastTest1()._leftLong = minUpper20 - bb_120_M5.Upper(1);
   GetLastTest1()._leftShort = bb_120_M5.Lower(1) - maxLower20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;

//// M1

   //36
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //37
   Create();
   GetLastTest1()._leftLong = minUpper20 - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - maxLower20; 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

//// LEVELS

   //38
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120.MA(1) - MA_240.MA(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.MA(1) - MA_240.MA(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //39
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_120H1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_120H1.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //40
   Create(9);
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_120H1.Middle(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_120H1.Middle(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //41
   Create();
   GetLastTest1()._leftLong = MathAbs(minUpper20 - BB_100D1.Upper(1));
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_100D1.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //42
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H4.Upper(1) - minUpper20);
   GetLastTest1()._leftShort = MathAbs(maxLower20 - BB_120H4.Lower(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

///// ATR + SAW + MAXVOL

   //43
   Create(10);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //44
   Create(11);
   GetLastTest1()._leftLong = saw1000;
   GetLastTest1()._leftShort = saw1000;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //45
   Create(11);
   GetLastTest1()._leftLong = saw500;
   GetLastTest1()._leftShort = saw500;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 20;

   //46
   Create(12);
   GetLastTest1()._leftLong = saw300;
   GetLastTest1()._leftShort = saw300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //47
   Create(12);
   GetLastTest1()._leftLong = saw100;
   GetLastTest1()._leftShort = saw100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //48
   Create(13);
   GetLastTest1()._leftLong = KK200;
   GetLastTest1()._leftShort = KK200;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //49
   Create(13);
   GetLastTest1()._leftLong = KK100;
   GetLastTest1()._leftShort = KK100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //50
   Create(13);
   GetLastTest1()._leftLong = KK50;
   GetLastTest1()._leftShort = KK50;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //51
   Create(13);
   GetLastTest1()._leftLong = KK20;
   GetLastTest1()._leftShort = KK20;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //52
   Create(15);
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //53
   Create(15);
   GetLastTest1()._leftLong = maxVolM15(50);
   GetLastTest1()._leftShort = maxVolM15(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;

   //54
   Create(15);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 2000;

///// RSI

   //55
   Create(17);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBar(waveBear.IndexLow(),1);
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBar(waveBull.IndexHigh(),1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //56
   Create(17);
   GetLastTest1()._leftLong =  RSITouchBBLow(1);
   GetLastTest1()._leftShort = RSITouchBBHigh(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 5;

   //57
   Create(17);
   GetLastTest1()._leftLong = RSITouchMA240Low(1);
   GetLastTest1()._leftShort = RSITouchMA240High(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 10;

   //58
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLow(20,1);
   GetLastTest1()._leftShort = RSIAverageHigh(20,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //59
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLow(10,1);
   GetLastTest1()._leftShort = RSIAverageHigh(10,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //60
   Create(18);
   GetLastTest1()._leftLong = RSIAverageLow(5,1);
   GetLastTest1()._leftShort = RSIAverageHigh(5,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //61
   Create(18);
   GetLastTest1()._leftLong = HowManyCandNonStop(8);
   GetLastTest1()._leftShort = HowManyCandNonStop(8);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

///// BARS

   //62
   Create(19);
   GetLastTest1()._leftLong = Bar(1).BodySize();
   GetLastTest1()._leftShort = Bar(1).BodySize();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 700;

   //63
   Create(20);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //64
   Create(20);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //65
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_D1,0) - Bar(1).High()) / (MathAbs(Bar(1).Close() - bb_120.Upper(1)) < DBL_EPSILON ? DBL_EPSILON : Bar(1).Close() - bb_120.Upper(1));
   GetLastTest1()._leftShort = (Bar(1).Low() - iLow(_Symbol,PERIOD_D1,0)) / (MathAbs(bb_120.Lower(1) - Bar(1).Close()) < DBL_EPSILON ? DBL_EPSILON : bb_120.Lower(1) - Bar(1).Close());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2.5;

////  Length

   //66
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? waveBullLength : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? waveBearLength : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;


   //67
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? arrayAquaBull.Total() : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? arrayAquaBear.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //68
   Create(21);
   GetLastTest1()._leftLong = waveBullInto ? totalGoldSpecialBull : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? totalGoldSpecialBear : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //69
   Create(21);
   GetLastTest1()._leftLong = MA_240.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240.IndexTouchBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //70
   Create(26);
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //71
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //72
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 30;

   //73
   Create();
   GetLastTest1()._leftLong = aquaBullInto ? Bars(_Symbol,PERIOD_M15,aquaBullStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._leftShort = aquaBearInto ? Bars(_Symbol,PERIOD_M15,aquaBearStart,TimeCurrent()) : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //74
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHigh(200,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILow(200,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //75
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? RSIHigh(400,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILow(400,waveBull.IndexHigh()) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //76
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,200,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //77
   Create(17);
   GetLastTest1()._leftLong = waveBearInto ? iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._leftShort = waveBullInto ? iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 4000;

   //78
   Create(17);
   GetLastTest1()._leftLong = waveBullInto ? iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - 
      iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh())) : INT_MAX;
   GetLastTest1()._leftShort = waveBearInto ? iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) -
      iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 5000;


  ///MQL
   for(int i = 0; i < ExtArrInd.Arr_cci().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

   //?
   Create(17);
   GetLastTest1()._leftLong = MA_240.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240.IndexTouchBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
   
   //?
   Create(17);
   GetLastTest1()._leftLong = bb_120.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120.IndexTouchUpperBottom();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
}
