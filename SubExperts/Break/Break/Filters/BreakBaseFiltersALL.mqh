#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CBreakBaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CBreakBaseFiltersAll(){};

   protected: void CreateAndAdd_P1(); 
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};

};


void CBreakBaseFiltersAll::CreateAndAdd_P1()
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

   CArraySubWave *arrayPurpleBull = ExtExpert._arrayPurpleBull;
   CAreaWave* purpleBull = arrayPurpleBull.At(arrayPurpleBull.Total() - 1);
   CArraySubWave *arrayPurpleBear = ExtExpert._arrayPurpleBear;
   CAreaWave* purpleBear = arrayPurpleBear.At(arrayPurpleBear.Total() - 1);

   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();

   datetime aquaBullStart = (aquaBull != NULL) ? aquaBull.Start() : 0;
   datetime aquaBearStart = (aquaBear != NULL) ? aquaBear.Start() : 0;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;
   int purpleBullLength = (purpleBull != NULL) ? purpleBull.Length() : 0;
   int purpleBearLength = (purpleBear != NULL) ? purpleBear.Length() : 0;

   bool purpleBullInto = (purpleBull != NULL) ? purpleBull.Into() : false;
   bool purpleBearInto = (purpleBear != NULL) ? purpleBear.Into() : false;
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

   double saw_100 = Saw(100,1);
   double saw_300 = Saw(300,1);
   double saw_500 = Saw(500,1);
   double saw_1000 = Saw(1000,1);

   double KK_200 = KK(200,1,PERIOD_M15);
   double KK_100 = KK(100,1,PERIOD_M15);
   double KK_50 = KK(50,1,PERIOD_M15);
   double KK_25 = KK(25,1,PERIOD_M15);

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

   double minUpper100 = INT_MAX;
   double maxLower100 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      minUpper100 = MathMin(bb_120.Upper(i),minUpper100);
      maxLower100 = MathMax(bb_120.Lower(i),maxLower100);
   }

   double k_ATR = 1000 / ATR(1);
      
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create();
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MIN;

   //1
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullLengthH1 : INT_MIN;

   //2
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MIN;

   //3
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MIN;

   //4
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && blueBullIntoH1) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBearIntoH1 && blueBearIntoH1) ? 1 : 0;

   //5
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && blueBearIntoH1) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBullIntoH1 && blueBullIntoH1) ? 1 : 0;

///

   //6
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && aquaBullIntoH1) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBearIntoH1 && aquaBearIntoH1) ? 1 : 0;

   //7
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && aquaBearIntoH1) ? 1 : 0;
   GetLastTest1()._leftShort = (waveBullIntoH1 && aquaBullIntoH1) ? 1 : 0;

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
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;

   //12
   Create();
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;

   //13
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : INT_MIN;

////

   //14
   Create();
   GetLastTest1()._leftLong = BB_120H4.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120H4.Delta(1) * k_ATR;

   //15
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120H1.Delta(1) * k_ATR;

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
   GetLastTest1()._leftLong = bb_120_M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(1) * k_ATR;

////

   //19
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H1.Middle(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(purpleBearLength) - max_Lower_Purple) * k_ATR;

   //20
   Create();
   GetLastTest1()._leftLong = MathAbs(min_Upper_Purple - BB_120H1.Middle(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = MathAbs(max_Lower_Purple - BB_120H1.Middle(purpleBearLength)) * k_ATR;

   //21
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - max_Lower_Purple) * k_ATR;

   //22
   Create();
   GetLastTest1()._leftLong = MathAbs(BB_120H4.Upper(1) - min_Upper_Purple) * k_ATR;
   GetLastTest1()._leftShort = MathAbs(max_Lower_Purple - BB_120H4.Lower(1)) * k_ATR;

   //23
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_100D1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100D1.Middle(1) - max_Lower_Purple) * k_ATR;

////

   //24
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(10) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(10)) * k_ATR;

   //25
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(10) - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - BB_120H4.Middle(10)) * k_ATR;

   //26
   Create();
   GetLastTest1()._leftLong = (BB_100D1.Middle(10) - BB_100D1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100D1.Middle(1) - BB_100D1.Middle(10)) * k_ATR;

   //27
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(BB_120H1.IndexMaxMA(100)) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(BB_120H1.IndexMinMA(100))) * k_ATR;

   //28
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(BB_120H1.IndexMaxMA(200)) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(BB_120H1.IndexMinMA(250))) * k_ATR;

   //29
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(BB_120H1.IndexMaxMA(500)) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(BB_120H1.IndexMinMA(500))) * k_ATR;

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
   GetLastTest1()._leftLong = (bb_120_M5.Upper(5) - bb_120_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(1) - bb_120_M5.Lower(5)) * k_ATR;

   //40
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Lower(1) - BB_120H1.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Upper(5) - BB_120H1.Upper(1)) * k_ATR;

   //41
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Lower(1) - BB_120H4.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Upper(5) - BB_120H4.Upper(1)) * k_ATR;

   //42
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(1) - max_Lower_Purple) * k_ATR;

   //43
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Lower(1) - max_Lower_Purple) * k_ATR;

   //44
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);

   //45
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(1) > BB_120H1.Middle(10)  ? 1 : 0;
   GetLastTest1()._leftShort = BB_120H1.Middle(10) > BB_120H1.Middle(1) ? 1 : 0;

   //46
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) > BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) < BB_100D1.Middle(5) ? 1 : 0);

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
   GetLastTest1()._leftLong = (BB_120H1.Upper(1) - min_Upper_Purple) * k_ATR;
   GetLastTest1()._leftShort = (max_Lower_Purple - BB_120H1.Lower(1)) * k_ATR;

   //52
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - max_Lower_Purple) * k_ATR;

//////
////Under//Over

   //53
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000);

   //54
   Create();
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(500);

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
   Create(8);
   GetLastTest1()._leftLong = KK_200;
   GetLastTest1()._leftShort = KK_200;

   //71
   Create();
   GetLastTest1()._leftLong = maxVolM15(25,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(25,purpleBearLength) * k_ATR;

   //72
   Create();
   GetLastTest1()._leftLong = maxVolM15(50,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(50,purpleBearLength) * k_ATR;

   //73
   Create();
   GetLastTest1()._leftLong = maxVolM15(100,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(100,purpleBearLength) * k_ATR;

   //74
   Create();
   GetLastTest1()._leftLong = maxVolM15(300,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(300,purpleBearLength) * k_ATR;

   //75
   Create();
   GetLastTest1()._leftLong = maxVolM15(1000,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(1000,purpleBearLength) * k_ATR;

   //76
   Create();
   GetLastTest1()._leftLong = RSITouchBBLow(purpleBullLength);
   GetLastTest1()._leftShort = RSITouchBBHigh(purpleBearLength);

///

   //77
   Create();
   GetLastTest1()._leftLong = RSIAverageLow(5,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHigh(5,purpleBearLength);

   //78
   Create();
   GetLastTest1()._leftLong = RSIAverageLow(10,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHigh(10,purpleBearLength);

   //79
   Create();
   GetLastTest1()._leftLong = RSIAverageLow(20,purpleBullLength);
   GetLastTest1()._leftShort = RSIAverageHigh(20,purpleBearLength);

   //80
   Create();
   GetLastTest1()._leftLong = RSILow(50,purpleBullLength);
   GetLastTest1()._leftShort = RSIHigh(50,purpleBearLength);

   //81
   Create();
   GetLastTest1()._leftLong = RSILow(100,purpleBullLength);
   GetLastTest1()._leftShort = RSIHigh(100,purpleBearLength);

////  Length

   //82
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIHigh(200,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILow(200,waveBull.IndexHigh()) : 0;

   //83
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIHigh(400,waveBear.IndexLow()) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSILow(400,waveBull.IndexHigh()) : 0;

   //84
   Create();
   GetLastTest1()._leftLong = waveBearInto ? RSIBullWithSearchFirstBar(waveBear.IndexLow(),1) : 0;
   GetLastTest1()._leftShort = waveBullInto ? RSIBearWithSearchFirstBar(waveBull.IndexHigh(),1) : 0;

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
   GetLastTest1()._leftLong = HowManyCandNonStop(8,1);
   GetLastTest1()._leftShort = HowManyCandNonStop(8,1);

   //88
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(50,purpleBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(50,purpleBearLength);

   //89
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(100,purpleBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(100,purpleBearLength);

   //90
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_D1,0) - Bar(1).High()) / (MathAbs(Bar(1).Close() - bb_120.Upper(1)) + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).Low() - iLow(_Symbol,PERIOD_D1,0)) / (MathAbs(bb_120.Lower(1) - Bar(1).Close()) + DBL_EPSILON);

   //91
   Create();
   GetLastTest1()._leftLong = (Bar(1).Open() - Bar(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).Close() - Bar(1).Open()) * k_ATR;

   //92
   Create();
   GetLastTest1()._leftLong = Bar(1).ShadeHigh() * k_ATR;
   GetLastTest1()._leftShort = Bar(1).ShadeLow() * k_ATR;

   //93
   Create();
   GetLastTest1()._leftLong = (Bar(1).Open() - Bar(1).Close()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).Close() - Bar(1).Open()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);

   //94
   Create();
   GetLastTest1()._leftLong = iLowest(_Symbol,PERIOD_M15,MODE_LOW,100);
   GetLastTest1()._leftShort = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,100);

   //95
   Create();
   GetLastTest1()._leftLong = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,200,waveBull.IndexHigh()))) * k_ATR : INT_MIN;

   //96
   Create();
   GetLastTest1()._leftLong = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBullInto ? (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;

   //97
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR : INT_MIN;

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
   for(int i = 0; i < ExtArrInd.Arr_cci().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }
   //108-113
   for(int i = 0; i < ExtArrInd.Arr_demarker().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }
   //114-119
   for(int i = 0; i < ExtArrInd.Arr_momentum().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }
   //120-125
   for(int i = 0; i < ExtArrInd.Arr_rsi().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }
   //126-131
   for(int i = 0; i < ExtArrInd.Arr_rvi().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }
   //132-137
   for(int i = 0; i < ExtArrInd.Arr_wpr().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }
   //138-143
   for(int i = 0; i < ExtArrInd.Arr_bearsPower().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }
   //144-149
   for(int i = 0; i < ExtArrInd.Arr_bullsPower().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

//// NET ANALOGA

   //150
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) * k_ATR;

   //151
   Create();
   GetLastTest1()._leftLong = (BB_120_M1.Upper(1) - BB_120_M1.Upper(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(5) - BB_120_M1.Lower(1)) * k_ATR;

   //152
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - bb_120.Lower(1)) * k_ATR;

   //153
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(purpleBearLength) * k_ATR;

   //154
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(purpleBearLength) * k_ATR;

   //155
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(purpleBearLength) * k_ATR;

   //156
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(purpleBullLength) / (BB_120_M1.Delta(purpleBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(purpleBearLength) / (BB_120_M1.Delta(purpleBearLength) + DBL_EPSILON);

   //157
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(purpleBullLength) / (bb_120_M5.Delta(purpleBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(purpleBearLength) / (bb_120_M5.Delta(purpleBearLength) + DBL_EPSILON);

   //158
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120_M5.Upper(purpleBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(purpleBearLength) - max_Lower_Purple) * k_ATR;

   //159
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(purpleBullLength) - MA_240.MA(purpleBullLength)) / (bb_120.Middle(purpleBullLength) - bb_120.Upper(purpleBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240.MA(purpleBearLength) - bb_120.Lower(purpleBearLength)) / (bb_120.Lower(purpleBearLength) - bb_120.Middle(purpleBearLength) + DBL_EPSILON);
   
   //160
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(BB_120H1.IndexMaxMA(500)) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(BB_120H1.IndexMinMA(500))) * k_ATR;
   
   //161
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(300);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(300);

   //162
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(300);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(300);

   //163
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(100);

   //164
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(BB_120H1.IndexMaxMA(1500)) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(BB_120H1.IndexMinMA(1500))) * k_ATR;

   //165
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(1000);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(1000);

   //166
   Create();
   GetLastTest1()._leftLong = (min_Upper_Purple - bb_120.Upper(bb_120.IndexMinMA(300))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(300)) - max_Lower_Purple) * k_ATR;
   
   //167
   Create();
   GetLastTest1()._leftLong = maxVolM15(2500,purpleBullLength) * k_ATR;
   GetLastTest1()._leftShort = maxVolM15(2500,purpleBearLength) * k_ATR;
   
   ////168
   //Create();
   //GetLastTest1()._leftLong = maxVolM15(5000,purpleBullLength) * k_ATR;
   //GetLastTest1()._leftShort = maxVolM15(5000,purpleBearLength) * k_ATR;
}