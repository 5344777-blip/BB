#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CBreakM5BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CBreakM5BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBreakM5BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_360M5 = ExtExpert.GetBB_360_M5();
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

   CArraySubWave *arrayPurpleBull = ExtExpert._arrayPurpleBullM5;
   CAreaWave* purpleBull = arrayPurpleBull.At(arrayPurpleBull.Total() - 1);
   CArraySubWave *arrayPurpleBear = ExtExpert._arrayPurpleBearM5;
   CAreaWave* purpleBear = arrayPurpleBear.At(arrayPurpleBear.Total() - 1);

   CArrayMABear *arrayBlueBearM15 = waveBearM15.GetArrayBlue();
   CMABear*blueBearM15 = arrayBlueBearM15.At(arrayBlueBearM15.Total() - 1);
   CArrayMABull *arrayBlueBullM15 = waveBullM15.GetArrayBlue();
   CMABull *blueBullM15 = arrayBlueBullM15.At(arrayBlueBullM15.Total() - 1);
   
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

   int purpleBullLength = (purpleBull != NULL) ? purpleBull.Length() : 0;
   int purpleBearLength = (purpleBear != NULL) ? purpleBear.Length() : 0;

   bool purpleBullInto = (purpleBull != NULL) ? purpleBull.Into() : false;
   bool purpleBearInto = (purpleBear != NULL) ? purpleBear.Into() : false;

   int blueBullLengthM15 = (blueBullM15 != NULL) ? blueBullM15.Length() : 0;
   int blueBearLengthM15 = (blueBearM15 != NULL) ? blueBearM15.Length() : 0;
   bool blueBullIntoM15 = (blueBullM15 != NULL) ? blueBullM15.Into() : false;
   bool blueBearIntoM15 = (blueBearM15 != NULL) ? blueBearM15.Into() : false;
   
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

   double totalAquaSpecialBull = 0;
   double totalAquaSpecialBear = 0;
   for(int i = 0; i <= arrayAquaBull.Total() - 1; i++)
   {
      if(arrayAquaBull.At(i).IsSpecial())
         totalAquaSpecialBull++;
   }
   for(int i = 0; i <= arrayAquaBear.Total() - 1; i++)
   {
      if(arrayAquaBear.At(i).IsSpecial())
         totalAquaSpecialBear++;
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double saw_100 = SawM5(100,1);
   double saw_300 = SawM5(300,1);
   double saw_500 = SawM5(500,1);
   double saw_1000 = SawM5(1000,1);

   double KK_200 = KK(200,1,PERIOD_M5);
   double KK_100 = KK(100,1,PERIOD_M5);
   double KK_50 = KK(50,1,PERIOD_M5);
   double KK_25 = KK(20,1,PERIOD_M5);
   
   double min_Upper_Purple = INT_MAX;
   double max_Lower_Purple = INT_MIN;

   if(purpleBullInto)
      for(int i = 1; i <= purpleBullLength + 1; i++)
      {
         min_Upper_Purple = MathMin(bb_120.Upper(i),min_Upper_Purple);
      }

   if(purpleBearInto)
      for(int i = 1; i <= purpleBearLength + 1; i++)
      {
         max_Lower_Purple = MathMax(bb_120.Lower(i),max_Lower_Purple);
      }

   double maxLower100 = INT_MAX;
   double minUpper100 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      minUpper100 = MathMin(bb_120.Upper(i),minUpper100);
      maxLower100 = MathMax(bb_120.Lower(i),maxLower100);
   }

   double k_ATR = 1000 / ATR(1);


   //0
   Create();
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearLengthM15 : INT_MIN;

   //1
   Create();
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MIN;

   //2
   Create();
   GetLastTest1()._leftLong = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MIN;

   //3
   Create();
   GetLastTest1()._leftLong = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MIN;

   //4
   Create();
   GetLastTest1()._leftLong = (waveBullIntoM15 && blueBullIntoM15) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBearIntoM15 && blueBearIntoM15) ? 1 : 0;

   //5
   Create();
   GetLastTest1()._leftLong = (waveBearIntoM15 && blueBearIntoM15) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBullIntoM15 && blueBullIntoM15) ? 1 : 0;

///

   //6
   Create();
   GetLastTest1()._leftLong = (waveBullIntoM15 && aquaBullIntoM15) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBearIntoM15 && aquaBearIntoM15) ? 1 : 0;

   //7
   Create();
   GetLastTest1()._leftLong = (waveBearIntoM15 && aquaBearIntoM15) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBullIntoM15 && aquaBullIntoM15) ? 1 : 0;

   //8
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();

   //9
   Create();
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;

   //10
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;

   //11
   Create();
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullM15.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearM15.NewZIndex() : INT_MIN;

   //12
   Create();
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearM15.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullM15.NewZIndex() : INT_MIN;

   //13
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : INT_MIN;

////

   //14
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120H1.Delta(1) * k_ATR;

   //15
   Create();
   GetLastTest1()._leftLong = BB_360M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_360M5.Delta(1) * k_ATR;

   //16
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(1) * k_ATR;

   //17
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(purpleBearLength) * k_ATR;

   //18
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) * k_ATR;

////

   //19
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_360M5.Middle(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(purpleBearLength) - max_Lower_Purple) * k_ATR;

   //20
   Create();
   GetLastTest1()._leftLong = MathAbs(min_Upper_Purple - BB_360M5.Middle(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = MathAbs(max_Lower_Purple - BB_360M5.Middle(purpleBearLength)) * k_ATR;

   //21
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - max_Lower_Purple) * k_ATR;

   //22
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H1.Upper(1) - min_Upper_Purple) * k_ATR;
   GetLastTest1()._leftShort = MathAbs(max_Lower_Purple - BB_120H1.Lower(1)) * k_ATR;

   //23
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - max_Lower_Purple) * k_ATR;

////

   //24
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Middle(10) - BB_360M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) - BB_360M5.Middle(10)) * k_ATR;

   //25
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(10) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(10)) * k_ATR;

   //26
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(10) - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - BB_120H4.Middle(10)) * k_ATR;

   //27
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Middle(BB_360M5.IndexMaxMA(100)) - BB_360M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) - BB_360M5.Middle(BB_360M5.IndexMinMA(100))) * k_ATR;

   //28
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Middle(BB_360M5.IndexMaxMA(200)) - BB_360M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) - BB_360M5.Middle(BB_360M5.IndexMinMA(250))) * k_ATR;

   //29
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Middle(BB_360M5.IndexMaxMA(500)) - BB_360M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) - BB_360M5.Middle(BB_360M5.IndexMinMA(500))) * k_ATR;

   //30
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120.Upper(bb_120.IndexMinMA(25))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(25)) - max_Lower_Purple) * k_ATR;

   //31
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120.Upper(bb_120.IndexMinMA(50))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(50)) - max_Lower_Purple) * k_ATR;

   //32
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120.Upper(bb_120.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(100)) - max_Lower_Purple) * k_ATR;

   //33
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(10)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(10) - bb_120.Middle(1)) * k_ATR;

   //34
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(bb_120.IndexMaxMA(100)) - bb_120.Middle(1)) * k_ATR;

   //35
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(400))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(bb_120.IndexMaxMA(400)) - bb_120.Middle(1)) * k_ATR;

   //36
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(bb_120.IndexMaxMA(200)) - bb_120.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(200))) * k_ATR;

   //37
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(bb_120.IndexMaxMA(400)) - bb_120.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(400))) * k_ATR;

/////

   //38
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(5) - bb_120.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(1) - bb_120.Lower(5)) * k_ATR;

   //39
   Create();
   GetLastTest1()._leftLong = (BB_120_M1.Upper(5) - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - BB_120_M1.Lower(5)) * k_ATR;

   //40
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Lower(1) - BB_360M5.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Upper(5) - BB_360M5.Upper(1)) * k_ATR;

   //41
   Create(0);
   GetLastTest1()._leftLong = (BB_120H1.Lower(1) - BB_120H1.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Upper(5) - BB_120H1.Upper(1)) * k_ATR;

   //42
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - max_Lower_Purple) * k_ATR;

   //43
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Lower(1) - max_Lower_Purple) * k_ATR;

   //44
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) / (BB_120_M1.Delta(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(1) / (BB_120_M1.Delta(1) + DBL_EPSILON);

   //45
   Create();
   GetLastTest1()._leftLong = BB_360M5.Middle(1) > BB_360M5.Middle(10)  ? 1 : 0;
   GetLastTest1()._leftShort = BB_360M5.Middle(10) > BB_360M5.Middle(1) ? 1 : 0;

   //46
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_360M5.Middle(1) > BB_360M5.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_360M5.Middle(1) < BB_360M5.Middle(5) ? 1 : 0);

///

   //47
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - MA_240.MA(1)) / (bb_120.Middle(1) - bb_120.Upper(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240.MA(1) - bb_120.Lower(1)) / (bb_120.Lower(1) - bb_120.Middle(1) + DBL_EPSILON);

   //48
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(purpleBullLength) - MA_240.MA(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (MA_240.MA(purpleBearLength) - bb_120.Lower(purpleBearLength)) * k_ATR;

   //49
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - MA_240.MA(1)) * k_ATR;
   GetLastTest1()._leftShort = (MA_240.MA(1) - bb_120.Lower(1)) * k_ATR;

//////

   //50
   Create();
   GetLastTest1()._leftLong = ATR_P(1);
   GetLastTest1()._leftShort = ATR_P(1);

   //51
   Create();
   GetLastTest1()._leftLong = (BB_360M5.Upper(1) - min_Upper_Purple) * k_ATR;
   GetLastTest1()._leftShort = (max_Lower_Purple - BB_360M5.Lower(1)) * k_ATR;

   //52
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_360M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360M5.Middle(1) - max_Lower_Purple) * k_ATR;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;
   
//////
////Under//Over

   //53
   Create();
   GetLastTest1()._leftLong = BB_360M5.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_360M5.CountBarsUnderMiddle(1000);

   //54
   Create();
   GetLastTest1()._leftLong = BB_360M5.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_360M5.CountBarsUnderMiddle(500);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //55
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(50);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(50);

   //56
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(100);

   //57
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(300);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(300);

   //58
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(25);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(25);

   //59
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(50);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(50);

   //60
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(100);

   //61
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(25);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(25);

   //62
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(50);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(50);

/////

   //63
   Create();
   GetLastTest1()._leftLong = saw_100;
   GetLastTest1()._leftShort = saw_100;

   //64
   Create();
   GetLastTest1()._leftLong = saw_300;
   GetLastTest1()._leftShort = saw_300;

   //65
   Create();
   GetLastTest1()._leftLong = saw_500;
   GetLastTest1()._leftShort = saw_500;

   //66
   Create();
   GetLastTest1()._leftLong = saw_1000;
   GetLastTest1()._leftShort = saw_1000;

   //67
   Create();
   GetLastTest1()._leftLong = KK_25;
   GetLastTest1()._leftShort = KK_25;

   //68
   Create();
   GetLastTest1()._leftLong = KK_50;
   GetLastTest1()._leftShort = KK_50;

   //69
   Create();
   GetLastTest1()._leftLong = KK_100;
   GetLastTest1()._leftShort = KK_100;

   //70
   Create();
   GetLastTest1()._leftLong = KK_200;
   GetLastTest1()._leftShort = KK_200;

   //71
   Create();
   GetLastTest1()._leftLong = maxVolM5(25,purpleBullLength);
   GetLastTest1()._leftShort = maxVolM5(25,purpleBearLength);

   //72
   Create();
   GetLastTest1()._leftLong = maxVolM5(50,purpleBullLength);
   GetLastTest1()._leftShort = maxVolM5(50,purpleBearLength);

   //73
   Create();
   GetLastTest1()._leftLong = maxVolM5(100,purpleBullLength);
   GetLastTest1()._leftShort = maxVolM5(100,purpleBearLength);

   //74
   Create();
   GetLastTest1()._leftLong = maxVolM5(300,purpleBullLength);
   GetLastTest1()._leftShort = maxVolM5(300,purpleBearLength);

   //75
   Create();
   GetLastTest1()._leftLong = maxVolM5(1000,purpleBullLength);
   GetLastTest1()._leftShort = maxVolM5(1000,purpleBearLength);

   //76
   Create();
   GetLastTest1()._leftLong = RSITouchBBLowM5(purpleBullLength);
   GetLastTest1()._leftShort = RSITouchBBHighM5(purpleBearLength);

///

   //77
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(5,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHighM5(5,purpleBearLength);

   //78
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(10,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHighM5(10,purpleBearLength);

   //79
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(20,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHighM5(20,purpleBearLength);

   //80
   Create();
   GetLastTest1()._leftLong = RSILowM5(50,purpleBullLength);
   GetLastTest1()._leftShort = RSIHighM5(50,purpleBearLength);

   //81
   Create();
   GetLastTest1()._leftLong = RSILowM5(100,purpleBullLength);
   GetLastTest1()._leftShort = RSIHighM5(100,purpleBearLength);

////  Length

   //82
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM5(200,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM5(200,waveBull.IndexHigh()) : 0;

   //83
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIHighM5(400,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILowM5(400,waveBull.IndexHigh()) : 0;

   //84
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIBullWithSearchFirstBarM5(waveBear.IndexLow(),1) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSIBearWithSearchFirstBarM5(waveBull.IndexHigh(),1) : 0;

   //85
   Create();
   GetLastTest1()._leftLong = MA_240.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240.IndexTouchBottom();

   //86
   Create();
   GetLastTest1()._leftLong = bb_120.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120.IndexTouchUpperBottom();

////

   //87
   Create();
   GetLastTest1()._leftLong = HowManyCandNonStopM5(8,1);
   GetLastTest1()._leftShort = HowManyCandNonStopM5(8,1);

   //88
   Create();
   GetLastTest1()._leftLong = HowManyBearCandM5(50,purpleBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(50,purpleBearLength);

   //89
   Create();
   GetLastTest1()._leftLong = HowManyBearCandM5(100,purpleBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(100,purpleBearLength);

   //90
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_D1,0) - Bar_M5(1).High()) / (MathAbs(Bar_M5(1).Close() - bb_120.Upper(1)) + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M5(1).Low() - iLow(_Symbol,PERIOD_D1,0)) / (MathAbs(bb_120.Lower(1) - Bar_M5(1).Close()) + DBL_EPSILON);

   //91
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).Open() - Bar_M5(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar_M5(1).Close() - Bar_M5(1).Open()) * k_ATR;

   //92
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).ShadeHigh()) * k_ATR;
   GetLastTest1()._leftShort = (Bar_M5(1).ShadeLow()) * k_ATR;

   //93
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).Open() - Bar_M5(1).Close()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M5(1).Close() - Bar_M5(1).Open()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);

   //94
   Create();
   GetLastTest1()._leftLong = iLowest(_Symbol,PERIOD_M5,MODE_LOW,100);
   GetLastTest1()._leftShort = iHighest(_Symbol,PERIOD_M5,MODE_HIGH,100);

   //95
   Create();
   GetLastTest1()._leftLong = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,200,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? (iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,200,waveBull.IndexHigh()))) * k_ATR : INT_MIN;

   //96
   Create();
   GetLastTest1()._leftLong = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? (iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;

   //97
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow())) * k_ATR : INT_MIN;

   //98
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;

   //99
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;

   //100
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;

   //101
   Create();
   GetLastTest1()._leftLong = 1;
   GetLastTest1()._leftShort = 2;

  ///MQL 102-107
   for(int i = 0; i < ExtArrInd.Arr_cci_M5().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_M5().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }
   //108-113
   for(int i = 0; i < ExtArrInd.Arr_demarker_M5().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_M5().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }
   //114-119
   for(int i = 0; i < ExtArrInd.Arr_momentum_M5().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_M5().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }
   //120-125
   for(int i = 0; i < ExtArrInd.Arr_rsi_M5().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_M5().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }
   //126-131
   for(int i = 0; i < ExtArrInd.Arr_rvi_M5().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_M5().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }
   //132-137
   for(int i = 0; i < ExtArrInd.Arr_wpr_M5().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_M5().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }
   //138-143
   for(int i = 0; i < ExtArrInd.Arr_bearsPower_M5().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_M5().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }
   //144-149
   for(int i = 0; i < ExtArrInd.Arr_bullsPower_M5().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_M5().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }
}