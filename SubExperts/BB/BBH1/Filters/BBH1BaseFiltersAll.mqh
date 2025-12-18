#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"


class CBBH1BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CBBH1BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CBBH1BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayAquaBull *arrayAquaBullH1 = waveBullH1.GetArrayAqua();
   CAquaBull* aquaBullH1 = arrayAquaBullH1.At(arrayAquaBullH1.Total() - 1);
   CArrayAquaBear *arrayAquaBearH1 = waveBearH1.GetArrayAqua();
   CAquaBear* aquaBearH1 = arrayAquaBearH1.At(arrayAquaBearH1.Total() - 1);

   int aquaBullLength = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLength = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLength = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLength = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool aquaBullInto = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearInto = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;


   double rsiWaveBull = RSIBullWithSearchFirstBar(waveBullH1.Length() - waveBullH1.IndexHigh() + 1,waveBullH1.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBar(waveBearH1.Length() - waveBearH1.IndexLow() + 1,waveBearH1.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBar(waveBullH1.IndexHigh() - aquaBullLength + 1,aquaBullLength);
   double rsiBullLong = RSILow(400,waveBullH1.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBar(waveBearH1.IndexLow() - aquaBearLength + 1,aquaBearLength);
   double rsiBearShort = RSIHigh(400,waveBearH1.IndexLow());

   double deltaBBPenetrationLong = INT_MIN;
   double deltaBBPenetrationShort = INT_MIN;
   for(int i=1;i <= aquaBullLength;i++)
   {
      deltaBBPenetrationLong = MathMax(deltaBBPenetrationLong,BB_120H1.Lower(i) - Bar(i).Low());
   }
   for(int i=1;i <= aquaBearLength;i++)
   {
      deltaBBPenetrationShort = MathMax(deltaBBPenetrationShort,Bar(i).High() - BB_120H1.Upper(i));
   }

   double totalAquaSpecialBear = 0;
   double totalAquaSpecialBull = 0;
   for(int i=0; i <= arrayAquaBearH1.Total() - 1;i++)
   {
      if(arrayAquaBearH1.At(i).IsSpecial())
         totalAquaSpecialBear = totalAquaSpecialBear + 1;
   }
   for(int i=0; i <= arrayAquaBullH1.Total() - 1;i++)
   {
      if(arrayAquaBullH1.At(i).IsSpecial())
         totalAquaSpecialBull = totalAquaSpecialBull + 1;
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //2
   Create();
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //3
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //4
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(waveBullLength) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Lower(waveBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1200;

   //5
   Create(3);
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //6
   Create(4);
   GetLastTest1()._leftLong = BB_120H1.Lower(1) - BB_120H1.Lower(5);
   GetLastTest1()._leftShort = BB_120H1.Upper(5) - BB_120H1.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //7
   Create(4);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMA(150);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMA(150);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //8
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //9
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //10
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort =  Bar(1).Close() - bb_120_M5.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //11
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;

   //12
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //13
   Create(6);
   GetLastTest1()._leftLong = Saw(400,aquaBullLength);
   GetLastTest1()._leftShort = Saw(400,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //14
   Create(6);
   GetLastTest1()._leftLong = Saw(1000,aquaBullLength);
   GetLastTest1()._leftShort = Saw(1000,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //15
   Create(8);
   GetLastTest1()._leftLong = KK(400,aquaBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(400,aquaBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //16
   Create(9);
   GetLastTest1()._leftLong = KK(100,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //17
   Create(10);
   GetLastTest1()._leftLong = maxVolM15(200);
   GetLastTest1()._leftShort = maxVolM15(200);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //18
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //19
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //20
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //21
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHigh(aquaBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //22
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCand(200,aquaBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(200,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //23
   Create();
   GetLastTest1()._leftLong = Bar(1).IsBull() ? Bar(1).BodySize() : 0;
   GetLastTest1()._leftShort = Bar(1).IsBear() ? Bar(1).BodySize() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //24
   Create(17);
   GetLastTest1()._leftLong = Bar(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //25
   Create(17);
   GetLastTest1()._leftLong = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = Bar(1).BodySize() / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1;

   //26
   Create(16);
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,200);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 20;

   //27
   Create(18);
   GetLastTest1()._leftLong = K12Bear(100);
   GetLastTest1()._leftShort = K12Bull(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //28
   Create(19);
   GetLastTest1()._leftLong = arrayAquaBullH1.Total();
   GetLastTest1()._leftShort = arrayAquaBearH1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //29
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //30
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBullH1.IndexHigh()) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - iLow(_Symbol,PERIOD_M15,waveBearH1.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;

   //31
   Create();
   GetLastTest1()._leftLong = arrayAquaBullH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayAquaBullH1.At(arrayAquaBullH1.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBearH1.Total() > 1 ? Bars(_Symbol,PERIOD_M15,arrayAquaBearH1.At(arrayAquaBearH1.Total() - 2).Finish(),TimeCurrent()) : INT_MIN;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //32
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //33
   Create();
   GetLastTest1()._leftLong = arrayAquaBullH1.Total() > 1 ? (BB_120H1.Lower(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayAquaBullH1.At(arrayAquaBullH1.Total() - 2).Start())) - BB_120H1.Lower(1)) : INT_MIN;
   GetLastTest1()._leftShort = arrayAquaBearH1.Total() > 1 ? (BB_120H1.Upper(1) - BB_120H1.Upper(Bars(_Symbol,PERIOD_M15,TimeCurrent(),arrayAquaBearH1.At(arrayAquaBearH1.Total() - 2).Start()))) : INT_MIN;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //34
   Create(18);
   GetLastTest1()._leftLong = K12Bear(50);
   GetLastTest1()._leftShort = K12Bull(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;
   
   //35
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Upper(1) - BB_120H4.Upper(5);
   GetLastTest1()._leftShort = BB_120H4.Lower(5) - BB_120H4.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //36
   Create(0);
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120.Lower(5);
   GetLastTest1()._leftShort = bb_120.Upper(5) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //37
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //38
   Create();
   GetLastTest1()._leftLong = deltaBBPenetrationLong;
   GetLastTest1()._leftShort = deltaBBPenetrationShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //39
   Create();
   GetLastTest1()._leftLong = maxVolM15(100);
   GetLastTest1()._leftShort = maxVolM15(100);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //40
   Create();
   GetLastTest1()._leftLong = (Bar(1).Close() - BB_120H1.Lower(1))/BB_120H1.Delta(1);
   GetLastTest1()._leftShort = (BB_120H1.Upper(1) - Bar(1).Close())/BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;
   
   //41
   Create();
   GetLastTest1()._leftLong = Bar(1).IsBear() ? Bar(1).BodySize() : 0;
   GetLastTest1()._leftShort = Bar(1).IsBull() ? Bar(1).BodySize() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //42
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(20,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //43
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(50,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(50,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //44
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(100,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(100,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //45
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,1);
   GetLastTest1()._leftShort = RSIAverageLow(20,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //46
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(50,1);
   GetLastTest1()._leftShort = RSIAverageLow(50,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //47
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(100,1);
   GetLastTest1()._leftShort = RSIAverageLow(100,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //48
   Create();
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

  ///MQL
   for(int i = 0; i < ExtArrInd.Arr_cci_H1().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_H1().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker_H1().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_H1().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum_H1().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_H1().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi_H1().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_H1().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi_H1().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_H1().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr_H1().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_H1().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower_H1().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_H1().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower_H1().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_H1().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

}
