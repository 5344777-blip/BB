#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"

class CMA240M5BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CMA240M5BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


void CMA240M5BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM5;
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

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CArrayAquaBull *arrayAquaBullM15 = waveBullM15.GetArrayAqua();
   CAquaBull* aquaBullM15 = arrayAquaBullM15.At(arrayAquaBullM15.Total() - 1);
   CArrayAquaBear *arrayAquaBearM15 = waveBearM15.GetArrayAqua();
   CAquaBear* aquaBearM15 = arrayAquaBearM15.At(arrayAquaBearM15.Total() - 1);

   int goldBullLength = (goldBull != NULL) ? goldBull.Length() : 0;
   int goldBearLength = (goldBear != NULL) ? goldBear.Length() : 0;

   bool goldBullInto = (goldBull != NULL) ? goldBull.Into() : false;
   bool goldBearInto = (goldBear != NULL) ? goldBear.Into() : false;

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

   double rsiWaveBull = RSIBullWithSearchFirstBarM5(waveBull.Length() - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBarM5(waveBear.Length() - waveBear.IndexLow() + 1,waveBear.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBarM5(waveBull.IndexHigh() - goldBullLength + 1,goldBullLength);
   double rsiBullLong = RSILowM5(100,waveBull.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBarM5(waveBear.IndexLow() - goldBearLength + 1,goldBearLength);
   double rsiBearShort = RSIHighM5(100,waveBear.IndexLow());

   double saw100 = SawM5(100,1);
   double saw300 = SawM5(300,1);
   double saw500 = SawM5(500,1);
   double saw1000 = SawM5(1000,1);

   double deltaMAPenetrationLong = INT_MIN;
   double deltaMAPenetrationShort = INT_MIN;
   for(int i=1;i <= goldBullLength;i++)
   {
      deltaMAPenetrationLong = MathMax(deltaMAPenetrationLong,MA_240_M5.MA(i) - Bar_M5(i).Low());
   }
   for(int i=1;i <= goldBearLength;i++)
   {
      deltaMAPenetrationShort = MathMax(deltaMAPenetrationShort,Bar_M5(i).High() - MA_240_M5.MA(i));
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
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //2
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //3
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM15 && arrayWaveBullM15.Total() <= 3 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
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
   GetLastTest1()._finish = 300;

   //5
   Create(0);
   GetLastTest1()._leftLong = bb_120.Middle(10) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - bb_120.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //6
   Create();
   GetLastTest1()._leftLong = MA_240_M5.MA(1) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - MA_240_M5.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //7
   Create();
   GetLastTest1()._leftLong = MA_240_M5.MA(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - MA_240_M5.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //8
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //9
   Create();
   GetLastTest1()._leftLong = MA_240_M5.MA(1) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - MA_240_M5.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //10
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //11
   Create(2);
   GetLastTest1()._leftLong = (bb_120_M5.Lower(1) - MA_240_M5.MA(1)) / (bb_120_M5.Middle(1) - bb_120_M5.Lower(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240_M5.MA(1) - bb_120_M5.Upper(1)) / (bb_120_M5.Upper(1) - bb_120_M5.Middle(1) + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.2;

   //12
   Create();
   GetLastTest1()._leftLong = MA_240_M5.MA(goldBullLength) - bb_120_M5.Middle(waveBullLength);
   GetLastTest1()._leftShort = bb_120_M5.Middle(waveBearLength) - MA_240_M5.MA(goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1200;

   //13
   Create(3);
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //14
   Create(4);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - bb_120_M5.Lower(5);
   GetLastTest1()._leftShort = bb_120_M5.Upper(5) - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //15
   Create(4);
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderMA(150);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverMA(150);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //16
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //17
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar_M5(1).Close();
   GetLastTest1()._leftShort =  Bar_M5(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //18
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //19
   Create(6);
   GetLastTest1()._leftLong = saw100;
   GetLastTest1()._leftShort = saw100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //20
   Create(6);
   GetLastTest1()._leftLong = saw300;
   GetLastTest1()._leftShort = saw300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //21
   Create(6);
   GetLastTest1()._leftLong = saw500;
   GetLastTest1()._leftShort = saw500;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //22
   Create(6);
   GetLastTest1()._leftLong = saw1000;
   GetLastTest1()._leftShort = saw1000;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //23
   Create(8);
   GetLastTest1()._leftLong = KK(100,goldBullLength,PERIOD_M5);
   GetLastTest1()._leftShort = KK(100,goldBearLength,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //24
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //25
   Create(10);
   GetLastTest1()._leftLong = maxVolM5(40);
   GetLastTest1()._leftShort = maxVolM5(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //26
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //27
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //28
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //29
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHighM5(goldBullLength);
   GetLastTest1()._leftShort = RSITouchBBLowM5(goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //30
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCandM5(50,goldBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(50,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //31
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).Open() - Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - Bar_M5(1).Open() ;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //32
   Create(17);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeLow();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //33
   Create(17);
   GetLastTest1()._leftLong = Bar_M5(1).BodySize() / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M5(1).BodySize() / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //34
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M5,MODE_HIGH,80);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M5,MODE_LOW,80);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //35
   Create(18);
   GetLastTest1()._leftLong = K12BearM5(20);
   GetLastTest1()._leftShort = K12BullM5(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //36
   Create(18);
   GetLastTest1()._leftLong = K12BearM5(10);
   GetLastTest1()._leftShort = K12BullM5(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //37
   Create(19);
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //38
   Create(19);
   GetLastTest1()._leftLong = arrayGoldBull.Total();
   GetLastTest1()._leftShort = arrayGoldBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   
   //39
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //40
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - MA_240_M5.MA(1);
   GetLastTest1()._leftShort = MA_240_M5.MA(1) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;

   //41
   Create();
   GetLastTest1()._leftLong = arrayGoldBull.Total() > 1 ? Bars(_Symbol,PERIOD_M5,arrayGoldBull.At(arrayGoldBull.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._leftShort = arrayGoldBear.Total() > 1 ? Bars(_Symbol,PERIOD_M5,arrayGoldBear.At(arrayGoldBear.Total() - 2).Finish(),TimeCurrent()): INT_MIN;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //42
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //43
   Create();
   GetLastTest1()._leftLong = arrayGoldBull.Total() > 1 ? (MA_240_M5.MA(Bars(_Symbol,PERIOD_M5,TimeCurrent(),arrayGoldBull.At(arrayGoldBull.Total() - 2).Start())) - MA_240_M5.MA(1)) : INT_MIN;
   GetLastTest1()._leftShort = arrayGoldBear.Total() > 1 ? (MA_240_M5.MA(1) - MA_240_M5.MA(Bars(_Symbol,PERIOD_M5,TimeCurrent(),arrayGoldBear.At(arrayGoldBear.Total() - 2).Start()))) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //44
   Create(0);
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(5);
   GetLastTest1()._leftShort = bb_120.Lower(5) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //45
   Create(0);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - bb_120_M5.Lower(5);
   GetLastTest1()._leftShort = bb_120_M5.Upper(5) - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //46
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - BB_120_M1.Lower(5);
   GetLastTest1()._leftShort = BB_120_M1.Upper(5) - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //47
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //48
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationLong;
   GetLastTest1()._leftShort = deltaMAPenetrationShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //49
   Create();
   GetLastTest1()._leftLong = maxVolM5(20);
   GetLastTest1()._leftShort = maxVolM5(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //50
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).Close() - MA_240_M5.MA(1))/bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = (MA_240_M5.MA(1) - Bar_M5(1).Close())/bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;
   
   //51
   Create();
   GetLastTest1()._leftLong = MA_240_M5.MA(1) - bb_120_M5.Lower(1);
   GetLastTest1()._leftShort = bb_120_M5.Upper(1) - MA_240_M5.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //52
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(5,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(5,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //53
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(10,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(10,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //54
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(20,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(20,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //55
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(5,1);
   GetLastTest1()._leftShort = RSIAverageLowM5(5,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //56
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(10,1);
   GetLastTest1()._leftShort = RSIAverageLowM5(10,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //57
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(20,1);
   GetLastTest1()._leftShort = RSIAverageLowM5(20,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //58
   Create(19);
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //59
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : 0;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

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

   //106
   Create();
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearM15.NewZIndex() : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullM15.NewZIndex() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //107
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //108
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //108
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //110
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15 && aquaBearIntoM15) ? arrayAquaBearM15.Total() : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15 && aquaBullIntoM15) ? arrayAquaBullM15.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //111
   Create(0);
   GetLastTest1()._leftLong = bb_120.Middle(1) > bb_120.Middle(10)  ? 1 : 0;
   GetLastTest1()._leftShort = bb_120.Middle(10) > bb_120.Middle(1) ? 1 : 0;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //112
   Create();
   GetLastTest1()._leftLong = totalGoldSpecialBull;
   GetLastTest1()._leftShort = totalGoldSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //113
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - MA_240_M5.MA(1);
   GetLastTest1()._leftShort = MA_240_M5.MA(1) - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;
   
   //114
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) > bb_120.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) > BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (bb_120.Middle(1) < bb_120.Middle(5) ? 1 : 0) + (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) < BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;
}
