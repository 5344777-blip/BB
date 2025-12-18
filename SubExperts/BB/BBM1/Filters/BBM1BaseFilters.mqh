#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBBM1BaseFilters:public COptObj_BaseFilter
{
   public: CBBM1BaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBBM1BaseFilters::CBBM1BaseFilters()
{
   _minWeightForGroup = -4;
   _maxWeightForGroup = 4;
}


void CBBM1BaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CCustomMA *MA_240 = ExtExpert.GetMA_240_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayRed *arrayWaveBullM5 = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBullM5 = arrayWaveBullM5.At(arrayWaveBullM5.Total() - 1);
   CArrayRed *arrayWaveBearM5 = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBearM5 = arrayWaveBearM5.At(arrayWaveBearM5.Total() - 1);

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CArrayAquaBull *arrayAquaBullM5 = waveBullM5.GetArrayAqua();
   CAquaBull* aquaBullM5 = arrayAquaBullM5.At(arrayAquaBullM5.Total() - 1);
   CArrayAquaBear *arrayAquaBearM5 = waveBearM5.GetArrayAqua();
   CAquaBear* aquaBearM5 = arrayAquaBearM5.At(arrayAquaBearM5.Total() - 1);
   
   CArrayAquaBull *arrayAquaBullM15 = waveBullM15.GetArrayAqua();
   CAquaBull* aquaBullM15 = arrayAquaBullM15.At(arrayAquaBullM15.Total() - 1);
   CArrayAquaBear *arrayAquaBearM15 = waveBearM15.GetArrayAqua();
   CAquaBear* aquaBearM15 = arrayAquaBearM15.At(arrayAquaBearM15.Total() - 1);
   
   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   int waveBullLengthM15 = (waveBullM15 != NULL) ? waveBullM15.Length() : 0;
   int waveBearLengthM15 = (waveBearM15 != NULL) ? waveBearM15.Length() : 0;

   bool waveBullIntoM15 = (waveBullM15 != NULL) ? waveBullM15.Into() : false;
   bool waveBearIntoM15 = (waveBearM15 != NULL) ? waveBearM15.Into() : false;
   bool waveBullIntoM5 = (waveBullM5 != NULL) ? waveBullM5.Into() : false;
   bool waveBearIntoM5 = (waveBearM5 != NULL) ? waveBearM5.Into() : false;
   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int waveBullLengthM5 = (waveBullM5 != NULL) ? waveBullM5.Length() : 0;
   int waveBearLengthM5 = (waveBearM5 != NULL) ? waveBearM5.Length() : 0;
   
   int aquaBullLength = (aquaBull != NULL) ? aquaBull.Length() : 0;
   int aquaBearLength = (aquaBear != NULL) ? aquaBear.Length() : 0;
   int aquaBullLengthM5 = (aquaBullM5 != NULL) ? aquaBullM5.Length() : 0;
   int aquaBearLengthM5 = (aquaBearM5 != NULL) ? aquaBearM5.Length() : 0;

   bool aquaBullInto = (aquaBull != NULL) ? aquaBull.Into() : false;
   bool aquaBearInto = (aquaBear != NULL) ? aquaBear.Into() : false;

   int aquaBullLengthM15 = (aquaBullM15 != NULL) ? aquaBullM15.Length() : 0;
   int aquaBearLengthM15 = (aquaBearM15 != NULL) ? aquaBearM15.Length() : 0;

   bool aquaBullIntoM5 = (aquaBullM5 != NULL) ? aquaBullM5.Into() : false;
   bool aquaBearIntoM5 = (aquaBearM5 != NULL) ? aquaBearM5.Into() : false;
   bool aquaBullIntoM15 = (aquaBullM15 != NULL) ? aquaBullM15.Into() : false;
   bool aquaBearIntoM15 = (aquaBearM15 != NULL) ? aquaBearM15.Into() : false;

   double rsiWaveBull = RSIBullWithSearchFirstBarM1(MathMin(900,waveBullLength - waveBull.IndexHigh() + 1),waveBull.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBarM1(MathMin(900,waveBearLength - waveBear.IndexLow() + 1),waveBear.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBarM1(waveBull.IndexHigh() - aquaBullLength + 1,aquaBullLength);
   double rsiBullLong = RSILowM1(200,waveBull.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBarM1(waveBear.IndexLow() - aquaBearLength + 1,aquaBearLength);
   double rsiBearShort = RSIHighM1(200,waveBear.IndexLow());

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

   double deltaBBPenetrationLong = INT_MIN;
   for(int i=1;i <= aquaBullLength;i++)
   {
      deltaBBPenetrationLong = MathMax(deltaBBPenetrationLong,bb_120.Lower(i) - Bar_M1(i).Low());
   }

   double deltaBBPenetrationShort = INT_MIN;
   for(int i=1;i <= aquaBearLength;i++)
   {
      deltaBBPenetrationShort = MathMax(deltaBBPenetrationShort,Bar_M1(i).High() - bb_120.Upper(i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


// M15

   //0
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM15) ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM15) ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //1
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15) ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15) ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //3
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //4
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

// M5

   //5
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM5) ? waveBullLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM5) ? waveBearLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //6
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM5) ? waveBearLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM5) ? waveBullLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //7
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoM5 && aquaBullIntoM5) ? aquaBullLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoM5 && aquaBearIntoM5) ? aquaBearLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //8
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM5  && aquaBearIntoM5) ? aquaBearLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM5 && aquaBullIntoM5) ? aquaBullLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //9
   Create(0);
   GetLastTest1()._leftLong = bb_120_M15.Middle(10) - bb_120_M15.Middle(1);
   GetLastTest1()._leftShort = bb_120_M15.Middle(1) - bb_120_M15.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //10
   Create(0);
   GetLastTest1()._leftLong = bb_120_M5.Middle(10) - bb_120_M5.Middle(1);
   GetLastTest1()._leftShort = bb_120_M5.Middle(1) - bb_120_M5.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //11
   Create(0);
   GetLastTest1()._leftLong = bb_120.Middle(5) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - bb_120.Middle(5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   
   //12
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120_M15.Middle(1);
   GetLastTest1()._leftShort = bb_120_M15.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //13
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120_M5.Middle(1);
   GetLastTest1()._leftShort = bb_120_M5.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //15
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;
   
   //17
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //18
   Create(2);
   GetLastTest1()._leftLong = (bb_120.Lower(1) - MA_240.MA(1)) / (bb_120.Middle(1) - bb_120.Lower(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = (MA_240.MA(1) - bb_120.Upper(1)) / (bb_120.Upper(1) - bb_120.Middle(1) + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.2;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(waveBullLength) - bb_120.Lower(aquaBullLength);
   GetLastTest1()._leftShort = bb_120.Upper(aquaBearLength) - bb_120.Middle(waveBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1200;

   //21
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //22
   Create(3);
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //24
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120.Lower(5);
   GetLastTest1()._leftShort = bb_120.Upper(5) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //25
   Create(4);
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - bb_120_M5.Lower(5);
   GetLastTest1()._leftShort = bb_120_M5.Upper(5) - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //27
   Create(0);
   GetLastTest1()._leftLong = bb_120_M15.Upper(1) - bb_120_M15.Upper(5);
   GetLastTest1()._leftShort = bb_120_M15.Lower(5) - bb_120_M15.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //28
   Create(0);
   GetLastTest1()._leftLong = bb_120_M5.Upper(1) - bb_120_M5.Upper(5);
   GetLastTest1()._leftShort = bb_120_M5.Lower(5) - bb_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   
   //29
   Create(4);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //30
   Create(4);
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderMA(100);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverMA(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //31
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Upper(1) - Bar_M1(1).Close();
   GetLastTest1()._leftShort =  Bar_M1(1).Close() - bb_120_M5.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //33
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //34
   Create(6);
   GetLastTest1()._leftLong = SawM1(100,aquaBullLength);
   GetLastTest1()._leftShort = SawM1(100,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //35
   Create(6);
   GetLastTest1()._leftLong = SawM1(300,aquaBullLength);
   GetLastTest1()._leftShort = SawM1(300,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //36
   Create(8);
   GetLastTest1()._leftLong = KK(100,aquaBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,aquaBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //37
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //38
   Create(10);
   GetLastTest1()._leftLong = maxVolM1(40);
   GetLastTest1()._leftShort = maxVolM1(40);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //39
   Create();
   GetLastTest1()._leftLong = maxVolM1(20);
   GetLastTest1()._leftShort = maxVolM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //40
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //41
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //42
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //43
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHighM1(aquaBullLength);
   GetLastTest1()._leftShort = RSITouchBBLowM1(aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //44
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCandM1(50,aquaBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM1(50,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //45
   Create();
   GetLastTest1()._leftLong = Bar_M1(1).Close() - Bar_M1(1).Open();
   GetLastTest1()._leftShort = Bar_M1(1).Open() - Bar_M1(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //46
   Create();
   GetLastTest1()._leftLong = Bar_M1(1).IsBear() ? Bar_M1(1).BodySize() : 0;
   GetLastTest1()._leftShort = Bar_M1(1).IsBull() ? Bar_M1(1).BodySize() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //47
   Create(17);
   GetLastTest1()._leftLong = Bar_M1(1).ShadeLow();
   GetLastTest1()._leftShort = Bar_M1(1).ShadeHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //48
   Create(17);
   GetLastTest1()._leftLong = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar_M1(1).BodySize() / (Bar_M1(1).ShadeHigh() + Bar_M1(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //49
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M1,MODE_HIGH,80);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M1,MODE_LOW,80);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //50
   Create(18);
   GetLastTest1()._leftLong = K12BearM1(20);
   GetLastTest1()._leftShort = K12BullM1(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //51
   Create(18);
   GetLastTest1()._leftLong = K12BearM1(10);
   GetLastTest1()._leftShort = K12BullM1(10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //52
   Create(19);
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //53
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //54
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,waveBull.IndexHigh()) - bb_120.Lower(aquaBullLength);
   GetLastTest1()._leftShort = bb_120.Upper(aquaBearLength) -  iLow(_Symbol,PERIOD_M1,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;

   //55
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total() > 1 ? Bars(_Symbol,PERIOD_M1,arrayAquaBull.At(arrayAquaBull.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBear.Total() > 1 ? Bars(_Symbol,PERIOD_M1,arrayAquaBear.At(arrayAquaBear.Total() - 2).Finish(),TimeCurrent()): INT_MIN;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //56
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total() > 1 ? (bb_120.Lower(Bars(_Symbol,PERIOD_M1,TimeCurrent(),arrayAquaBull.At(arrayAquaBull.Total() - 2).Start())) - bb_120.Lower(aquaBullLength)) : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBear.Total() > 1 ? (bb_120.Upper(aquaBearLength) - bb_120.Upper(Bars(_Symbol,PERIOD_M1,TimeCurrent(),arrayAquaBear.At(arrayAquaBear.Total() - 2).Start()))) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //57
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //58
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //59
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //60
   Create();
   GetLastTest1()._leftLong = deltaBBPenetrationLong;
   GetLastTest1()._leftShort = deltaBBPenetrationShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //61
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM1(5,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM1(5,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //62
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM1(10,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM1(10,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //63
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM1(20,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM1(20,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;
   
   //64
   Create();
   GetLastTest1()._leftLong = RSIHighM1(50,aquaBullLength);
   GetLastTest1()._leftShort = RSILowM1(50,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //65
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM1(10,1);
   GetLastTest1()._leftShort = RSIAverageLowM1(10,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //66
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM1(20,1);
   GetLastTest1()._leftShort = RSIAverageLowM1(20,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //67
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : 0;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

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

   //106
   Create();
   GetLastTest1()._leftLong = waveBearIntoM5 ? waveBearM5.NewZIndex() : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM5 ? waveBullM5.NewZIndex() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //107
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoM5 ? waveBullLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoM5 ? waveBearLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //108
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM5 ? waveBearLengthM5 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM5 ? waveBullLengthM5 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //110
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoM5 && aquaBearIntoM5) ? arrayAquaBearM5.Total() : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoM5 && aquaBullIntoM5) ? arrayAquaBullM5.Total() : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //113
   Create();
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //110
   Create(0);
   GetLastTest1()._leftLong = (bb_120.MA(bb_120.IndexMaxMA(400,aquaBullLength)) - (bb_120.MA(aquaBullLength))) / (bb_120.Delta(aquaBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = ((bb_120.MA(aquaBearLength))) - bb_120.MA(bb_120.IndexMinMA(400,aquaBearLength)) / (bb_120.Delta(aquaBearLength) + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

}