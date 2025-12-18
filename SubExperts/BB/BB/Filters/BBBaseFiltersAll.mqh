#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CBBBaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CBBBaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBBBaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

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

   int aquaBullLength = (aquaBull != NULL) ? aquaBull.Length() : 0;
   int aquaBearLength = (aquaBear != NULL) ? aquaBear.Length() : 0;

   bool aquaBullInto = (aquaBull != NULL) ? aquaBull.Into() : false;
   bool aquaBearInto = (aquaBear != NULL) ? aquaBear.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;
   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   double deltaBBPenetrationLong = INT_MIN;
   double deltaBBPenetrationShort = INT_MIN;
   for(int i=1;i <= aquaBullLength;i++)
   {
      deltaBBPenetrationLong = MathMax(deltaBBPenetrationLong,bb_120.Lower(i) - Bar(i).Low());
   }
   for(int i=1;i <= aquaBearLength;i++)
   {
      deltaBBPenetrationShort = MathMax(deltaBBPenetrationShort,Bar(i).High() - bb_120.Upper(i));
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
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double saw_100 = Saw(100,1);
   double saw_300 = Saw(300,1);
   double saw_500 = Saw(500,1);
   double saw_1000 = Saw(1000,1);

   double KK_200 = KK(200,1,PERIOD_M15);
   double KK_100 = KK(100,1,PERIOD_M15);
   double KK_50 = KK(50,1,PERIOD_M15);
   double KK_25 = KK(25,1,PERIOD_M15);

   double k_ATR = 1000 / ATR(1);


   //0
   Create();
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MIN;

   //1
   Create();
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
   GetLastTest1()._leftLong = (waveBullIntoH1 && blueBullIntoH1) ? blueBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && blueBearIntoH1) ? blueBearLengthH1 : INT_MIN;

   //5
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && blueBearIntoH1) ? blueBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && blueBullIntoH1) ? blueBullLengthH1 : INT_MIN;

///

   //6
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && blueBullIntoH1) ? arrayBlueBullH1.Total() : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && blueBearIntoH1) ? arrayBlueBearH1.Total() : INT_MIN;

   //7
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && aquaBullIntoH1) ? arrayAquaBullH1.Total() : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && aquaBearIntoH1) ? arrayAquaBearH1.Total() : INT_MIN;

   //8
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && blueBearIntoH1) ? arrayBlueBearH1.Total() : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && blueBullIntoH1) ? arrayBlueBullH1.Total() : INT_MIN;

   //9
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && aquaBearIntoH1) ? arrayAquaBearH1.Total() : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && aquaBullIntoH1) ? arrayAquaBullH1.Total() : INT_MIN;

   //10
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();

   //11
   Create();
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;

   //12
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;

   //13
   Create();
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;

   //14
   Create();
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;

   //15
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : INT_MIN;

////

   //16
   Create();
   GetLastTest1()._leftLong = BB_120H4.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120H4.Delta(1) * k_ATR;

   //17
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120H1.Delta(1) * k_ATR;

   //18
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(1) * k_ATR;

   //19
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(1) * k_ATR;

////

   //20
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - bb_120.Upper(1)) * k_ATR;

   //21
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - bb_120.Upper(1)) * k_ATR;

   //22
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - BB_100D1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100D1.Middle(1) - bb_120.Upper(1)) * k_ATR;

////

   //23
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Middle(10) - BB_120H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Middle(1) - BB_120H1.Middle(10)) * k_ATR;

   //24
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(10) - BB_120H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) - BB_120H4.Middle(10)) * k_ATR;

   //25
   Create();
   GetLastTest1()._leftLong = (BB_100D1.Middle(10) - BB_100D1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100D1.Middle(1) - BB_100D1.Middle(10)) * k_ATR;

/////

   //26
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - bb_120.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Upper(5) - bb_120.Upper(1)) * k_ATR;

   //27
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Lower(1) - bb_120_M5.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Upper(5) - bb_120_M5.Upper(1)) * k_ATR;

   //28
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Lower(1) - Bar(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).Close() - bb_120_M5.Upper(1)) * k_ATR;

   //29
   Create();
   GetLastTest1()._leftLong = (BB_120H1.Upper(1) - BB_120H1.Upper(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Lower(5) - BB_120H1.Lower(1)) * k_ATR;

   //30
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Upper(1) - BB_120H4.Upper(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H4.Lower(5) - BB_120H4.Lower(1)) * k_ATR;

   //31
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - bb_120_M5.Lower(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Upper(1) - bb_120.Upper(1)) * k_ATR;

   //32
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - BB_120H1.Lower(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120H1.Upper(1) - bb_120.Upper(1)) * k_ATR;

   //33
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);

   //35
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) > BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) < BB_100D1.Middle(5) ? 1 : 0);

///

   //36
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - MA_240.MA(1)) / (bb_120.Middle(1) - bb_120.Lower(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240.MA(1) - bb_120.Upper(1)) / (bb_120.Upper(1) - bb_120.Middle(1) + DBL_EPSILON);

   //37
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(aquaBullLength) - bb_120.MA(waveBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.MA(waveBearLength) - bb_120.Upper(aquaBearLength)) * k_ATR;

   //38
   Create();
   GetLastTest1()._leftLong = deltaBBPenetrationLong;
   GetLastTest1()._leftShort = deltaBBPenetrationShort;

//////

   //39
   Create();
   GetLastTest1()._leftLong = ATR_P(1);
   GetLastTest1()._leftShort = ATR_P(1);

   //40
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(100);

   //41
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(200);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(200);

   //42
   Create();
   GetLastTest1()._leftLong = saw_100;
   GetLastTest1()._leftShort = saw_100;

   //43
   Create();
   GetLastTest1()._leftLong = saw_300;
   GetLastTest1()._leftShort = saw_300;

   //44
   Create();
   GetLastTest1()._leftLong = saw_500;
   GetLastTest1()._leftShort = saw_500;
   
   //44
   Create();
   GetLastTest1()._leftLong = saw_1000;
   GetLastTest1()._leftShort = saw_1000;

   //45
   Create();
   GetLastTest1()._leftLong = KK_25;
   GetLastTest1()._leftLong = KK_25;

   //46
   Create();
   GetLastTest1()._leftLong = KK_50;
   GetLastTest1()._leftLong = KK_50;

   //47
   Create();
   GetLastTest1()._leftLong = KK_100;
   GetLastTest1()._leftLong = KK_100;

   //48
   Create();
   GetLastTest1()._leftLong = KK_200;
   GetLastTest1()._leftLong = KK_200;

   //49
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(25);
   GetLastTest1()._leftShort = maxVolM15(25);

   //50
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(50);
   GetLastTest1()._leftShort = maxVolM15(50);

   //51
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);

   //52
   Create();
   GetLastTest1()._leftLong = maxVolM15(300);
   GetLastTest1()._leftShort = maxVolM15(300);

   //53
   Create();
   GetLastTest1()._leftLong = maxVolM15(1000);
   GetLastTest1()._leftShort = maxVolM15(1000);

   //54
   Create();
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBar(waveBullLength - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBar(waveBearLength - waveBear.IndexLow() + 1,waveBear.IndexLow());

   //55
   Create();
   GetLastTest1()._leftLong = RSILow(100,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIHigh(100,waveBear.IndexLow());

   //56
   Create();
   GetLastTest1()._leftLong = RSILow(300,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIHigh(300,waveBear.IndexLow());

   //57
   Create();
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - aquaBullLength + 1,aquaBullLength);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - aquaBearLength + 1,aquaBearLength);

   //58
   Create();
   GetLastTest1()._leftLong = RSILow(300,waveBull.IndexHigh())/(RSIBearWithSearchFirstBar(waveBull.IndexHigh() - aquaBullLength + 1,aquaBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = RSIHigh(300,waveBear.IndexLow())/(RSIBullWithSearchFirstBar(waveBear.IndexLow() - aquaBearLength + 1,aquaBearLength) + DBL_EPSILON);

   //59
   Create();
   GetLastTest1()._leftLong = RSITouchBBHigh(aquaBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(aquaBearLength);

   //60
   Create();
   GetLastTest1()._leftLong = RSITouchBBHigh(1);
   GetLastTest1()._leftShort = RSITouchBBLow(1);

///

   //61
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(5,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(5,aquaBearLength);

   //62
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(10,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(10,aquaBearLength);

   //63
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(20,aquaBearLength);

   //64
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,1);
   GetLastTest1()._leftShort = RSIAverageLow(20,1);

   //65
   Create();
   GetLastTest1()._leftLong = RSIHigh(50,aquaBullLength);
   GetLastTest1()._leftShort = RSILow(50,aquaBearLength);

   //66
   Create();
   GetLastTest1()._leftLong = RSIHigh(100,aquaBullLength);
   GetLastTest1()._leftShort = RSILow(100,aquaBearLength);

////

   //67
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(50,aquaBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(50,aquaBearLength);

   //68
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(100,aquaBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(100,aquaBearLength);

   //69
   Create();
   GetLastTest1()._leftLong = (Bar(1).Open() - Bar(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).Close() - Bar(1).Open()) * k_ATR;

   //70
   Create(17);
   GetLastTest1()._leftLong = (Bar(1).ShadeHigh() + Bar(1).ShadeLow()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).ShadeHigh() + Bar(1).ShadeLow()) * k_ATR;

   //71
   Create(17);
   GetLastTest1()._leftLong = (Bar(1).Open() - Bar(1).Close()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).Close() - Bar(1).Open()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);

   //72
   Create();
   GetLastTest1()._leftLong = K12Bear(10);
   GetLastTest1()._leftShort = K12Bull(10);

   //73
   Create();
   GetLastTest1()._leftLong = K12Bear(25);
   GetLastTest1()._leftShort = K12Bull(25);

   //74
   Create();
   GetLastTest1()._leftLong = K12Bear(50);
   GetLastTest1()._leftShort = K12Bull(50);

   //75
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,100);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,100);

   //76
   Create();
   GetLastTest1()._leftLong = (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - bb_120.Lower(aquaBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Upper(aquaBearLength) -  iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR;

   //77
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayAquaBull.At(arrayAquaBull.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBear.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayAquaBear.At(arrayAquaBear.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;

   //78
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total() > 1 ? (bb_120.Lower(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayAquaBull.At(arrayAquaBull.Total() - 2).Start())) - bb_120.Lower(aquaBullLength)) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBear.Total() > 1 ? (bb_120.Upper(aquaBearLength) - bb_120.Upper(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayAquaBear.At(arrayAquaBear.Total() - 2).Start()))) * k_ATR : INT_MIN;

   //79
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;

   //80
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;

   //81
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;

  ///MQL 82-87
   for(int i = 0; i < ExtArrInd.Arr_cci().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }
   //88-93
   for(int i = 0; i < ExtArrInd.Arr_demarker().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }
   //94-99
   for(int i = 0; i < ExtArrInd.Arr_momentum().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }
   //100-105
   for(int i = 0; i < ExtArrInd.Arr_rsi().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }
   //106-111
   for(int i = 0; i < ExtArrInd.Arr_rvi().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }
   //118-123
   for(int i = 0; i < ExtArrInd.Arr_bearsPower().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }
   //121-128
   for(int i = 0; i < ExtArrInd.Arr_bullsPower().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

//// NET ANALOGA

   //129
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) * k_ATR;

   //130
   Create();
   GetLastTest1()._leftLong = (BB_120_M1.Lower(1) - BB_120_M1.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Upper(5) - BB_120_M1.Upper(1)) * k_ATR;

   //131
   Create();
   GetLastTest1()._leftLong = (bb_120.Lower(1) - BB_120_M1.Lower(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Upper(1) - bb_120.Upper(1)) * k_ATR;

   //132
   Create();
   GetLastTest1()._leftLong = (Bar(1).Close() - BB_120_M1.Lower(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Upper(1) - Bar(1).Close()) * k_ATR;
};
