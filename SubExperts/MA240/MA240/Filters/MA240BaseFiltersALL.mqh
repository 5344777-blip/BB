#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"

class CMA240BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CMA240BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


void CMA240BaseFiltersAll::CreateAndAdd_P1()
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

   int goldBullLength = (goldBull != NULL) ? goldBull.Length() : 0;
   int goldBearLength = (goldBear != NULL) ? goldBear.Length() : 0;

   bool goldBullInto = (goldBull != NULL) ? goldBull.Into() : false;
   bool goldBearInto = (goldBear != NULL) ? goldBear.Into() : false;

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

   double rsiWaveBull = RSIBullWithSearchFirstBar(waveBull.Length() - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBar(waveBear.Length() - waveBear.IndexLow() + 1,waveBear.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - goldBullLength + 1,goldBullLength);
   double rsiBullLong = RSILow(100,waveBull.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - goldBearLength + 1,goldBearLength);
   double rsiBearShort = RSIHigh(100,waveBear.IndexLow());

   double saw100 = Saw(100,1);
   double saw300 = Saw(300,1);
   double saw500 = Saw(500,1);
   double saw1000 = Saw(1000,1);

   double deltaMAPenetrationLong = INT_MIN;
   double deltaMAPenetrationShort = INT_MIN;
   for(int i=1;i <= goldBullLength;i++)
   {
      deltaMAPenetrationLong = MathMax(deltaMAPenetrationLong,MA_240.MA(i) - Bar(i).Low());
   }
   for(int i=1;i <= goldBearLength;i++)
   {
      deltaMAPenetrationShort = MathMax(deltaMAPenetrationShort,Bar(i).High() - MA_240.MA(i));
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
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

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
   GetLastTest1()._leftLong = (waveBullIntoH1 && arrayWaveBullH1.Total() <= 3 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MAX;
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
   GetLastTest1()._finish = 300;

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //6
   Create();
   GetLastTest1()._leftLong = MA_240.MA(1) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - MA_240.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //7
   Create();
   GetLastTest1()._leftLong = MA_240.MA(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - MA_240.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //8
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //9
   Create();
   GetLastTest1()._leftLong = MA_240.MA(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - MA_240.MA(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //10
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //11
   Create(2);
   GetLastTest1()._leftLong = (bb_120.Lower(1) - MA_240.MA(1)) / (bb_120.Middle(1) - bb_120.Lower(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240.MA(1) - bb_120.Upper(1)) / (bb_120.Upper(1) - bb_120.Middle(1) + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.2;

   //12
   Create();
   GetLastTest1()._leftLong = MA_240.MA(goldBullLength) - bb_120.MA(waveBullLength);
   GetLastTest1()._leftShort = bb_120.MA(waveBearLength) - MA_240.MA(goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1200;

   //13
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //14
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120.Lower(5);
   GetLastTest1()._leftShort = bb_120.Upper(5) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //15
   Create(4);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(150);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(150);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //16
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //17
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //18
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //19
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;

   //20
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //21
   Create(6);
   GetLastTest1()._leftLong = saw100;
   GetLastTest1()._leftShort = saw100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //22
   Create(6);
   GetLastTest1()._leftLong = saw300;
   GetLastTest1()._leftShort = saw300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //23
   Create(6);
   GetLastTest1()._leftLong = saw500;
   GetLastTest1()._leftShort = saw500;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //24
   Create(6);
   GetLastTest1()._leftLong = saw1000;
   GetLastTest1()._leftShort = saw1000;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //25
   Create(8);
   GetLastTest1()._leftLong = KK(100,goldBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,goldBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //26
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //27
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(40);
   GetLastTest1()._leftShort = maxVolM15(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //28
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //29
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //30
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //31
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHigh(goldBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //32
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCand(50,goldBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(50,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //33
   Create();
   GetLastTest1()._leftLong = Bar(1).Open() - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - Bar(1).Open();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //34
   Create(17);
   GetLastTest1()._leftLong = Bar(1).ShadeLow();
   GetLastTest1()._leftShort = Bar(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //35
   Create(17);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //36
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,80);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,80);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //37
   Create(18);
   GetLastTest1()._leftLong = K12Bear(20);
   GetLastTest1()._leftShort = K12Bull(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //38
   Create(18);
   GetLastTest1()._leftLong = K12Bear(10);
   GetLastTest1()._leftShort = K12Bull(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //39
   Create(19);
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //40
   Create(19);
   GetLastTest1()._leftLong = arrayGoldBull.Total();
   GetLastTest1()._leftShort = arrayGoldBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   
   //41
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //42
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - MA_240.MA(1);
   GetLastTest1()._leftShort = MA_240.MA(1) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;

   //43
   Create();
   GetLastTest1()._leftLong = arrayGoldBull.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayGoldBull.At(arrayGoldBull.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._leftShort = arrayGoldBear.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayGoldBear.At(arrayGoldBear.Total() - 2).Finish(),TimeCurrent()): INT_MIN;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //44
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //45
   Create();
   GetLastTest1()._leftLong = arrayGoldBull.Total() > 1 ? (MA_240.MA(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayGoldBull.At(arrayGoldBull.Total() - 2).Start())) - MA_240.MA(1)) : INT_MIN;
   GetLastTest1()._leftShort = arrayGoldBear.Total() > 1 ? (MA_240.MA(1) - MA_240.MA(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayGoldBear.At(arrayGoldBear.Total() - 2).Start()))) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //46
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(5);
   GetLastTest1()._leftShort = BB_120H1.Lower(5) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //47
   Create(0);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - bb_120_M5.Lower(5);
   GetLastTest1()._leftShort = bb_120_M5.Upper(5) - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //48
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - BB_120_M1.Lower(5);
   GetLastTest1()._leftShort = BB_120_M1.Upper(5) - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //49
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //50
   Create();
   GetLastTest1()._leftLong = deltaMAPenetrationLong;
   GetLastTest1()._leftShort = deltaMAPenetrationShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //51
   Create();
   GetLastTest1()._leftLong = maxVolM15(20);
   GetLastTest1()._leftShort = maxVolM15(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //52
   Create();
   GetLastTest1()._leftLong = (Bar(1).Close() - MA_240.MA(1))/bb_120.Delta(1);
   GetLastTest1()._leftShort = (MA_240.MA(1) - Bar(1).Close())/bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;
   
   //53
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - MA_240.MA(1);
   GetLastTest1()._leftShort = MA_240.MA(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //54
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(5,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(5,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //55
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(10,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(10,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //56
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,goldBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(20,goldBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //57
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(5,1);
   GetLastTest1()._leftShort = RSIAverageLow(5,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //58
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(10,1);
   GetLastTest1()._leftShort = RSIAverageLow(10,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //59
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,1);
   GetLastTest1()._leftShort = RSIAverageLow(20,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //60
   Create(19);
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //61
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : 0;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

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

   //106
   Create();
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //107
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //108
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //109
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && blueBearIntoH1) ? arrayBlueBearH1.Total() : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && blueBullIntoH1) ? arrayBlueBullH1.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //110
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && aquaBearIntoH1) ? arrayAquaBearH1.Total() : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && aquaBullIntoH1) ? arrayAquaBullH1.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //111
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(1) > BB_120H1.Middle(10)  ? 1 : 0;
   GetLastTest1()._leftShort = BB_120H1.Middle(10) > BB_120H1.Middle(1) ? 1 : 0;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //112
   Create(19);
   GetLastTest1()._leftLong = totalGoldSpecialBull;
   GetLastTest1()._leftShort = totalGoldSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //113
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - MA_240.MA(1);
   GetLastTest1()._leftShort = MA_240.MA(1) - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //114
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - MA_240.MA(1);
   GetLastTest1()._leftShort = MA_240.MA(1) - BB_120_M1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //115
   Create();
   GetLastTest1()._leftLong = (BB_120H4.Middle(1) > BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) > BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) > BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120H4.Middle(1) < BB_120H4.Middle(5) ? 1 : 0) + (BB_120H1.Middle(1) < BB_120H1.Middle(5) ? 1 : 0) + (BB_100D1.Middle(1) < BB_100D1.Middle(5) ? 1 : 0);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;
}
