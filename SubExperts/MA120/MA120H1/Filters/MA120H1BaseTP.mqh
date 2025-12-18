class CMA120H1BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position){};

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CMA120H1BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CMA120H1BaseTP::SetLevelLong()
{
   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M15().Middle(1) + PointATR(i * 100));
   }
}


void CMA120H1BaseTP::SetLevelShort()
{
   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M15().Middle(1) - PointATR(i * 100));
   }
}


void CMA120H1BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);
   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
 
   CArrayMABull*arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CArea* blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);
   CArrayMABear*arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CArea* blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);

   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;

   int blueBullLength = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLength = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int waveBullH1Length = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearH1Length = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   int numberBigWaveOpenBullH1 = waveBullH1.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBearH1 = waveBearH1.GetArrayMagenta().NumberWave(indexPosition);

   bool isSpecialBull = false;
   bool isSpecialBear = false;

   int countStopedGreenDayBear = waveBear != NULL ? (waveBearInto ? waveBear.CountStopedGreenDay(indexPosition) : 0) : 0;
   int countStopedGreenDayBull = waveBull != NULL ? (waveBullInto ? waveBull.CountStopedGreenDay(indexPosition) : 0) : 0;

   double rsiA10gBull = RSIAverageLow(10,blueBearLength);
   double rsiA20gBull = RSIAverageLow(20,blueBearLength);
   double rsiA10gBear = RSIAverageHigh(10,blueBullLength);
   double rsiA20gBear = RSIAverageHigh(20,blueBullLength);

   int numberBigWaveBullH1 = waveBullH1.GetArrayMagenta().NumberWave(1);
   int numberBigWaveBearH1 = waveBearH1.GetArrayMagenta().NumberWave(1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double h1Bear = 0;
   double h2Bear = 0;
   double h1Bull = 0;
   double h2Bull = 0;
   int countBarsAfterGreenBull = 0;
   int countBarsAfterGreenBear = 0;

   CGreenDayBullAdvanced *lastGreenDayBull = NULL;
   CGreenDayBearAdvanced *lastGreenDayBear = NULL;

   if(waveBull.TotalStopedGreenDays() > 0 && countStopedGreenDayBull >= 1)
   {
      lastGreenDayBull = waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1);
      isSpecialBull = lastGreenDayBull.GetContinue().IsSpecial();
      h1Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H1() : 0;
      h2Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H2() : 0;
      countBarsAfterGreenBull = Bars(_Symbol,PERIOD_M15,lastGreenDayBull.dtStopGreenDay,TimeCurrent());
   }

   if(waveBear.TotalStopedGreenDays() > 0 && countStopedGreenDayBear >= 1)
   {
      lastGreenDayBear = waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1);
      isSpecialBear = lastGreenDayBear.GetContinue().IsSpecial();
      h1Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H1() : 0;
      h2Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H2() : 0;
      countBarsAfterGreenBear = Bars(_Symbol,PERIOD_M15,lastGreenDayBear.dtStopGreenDay,TimeCurrent());
   }

   double totalBlueSpecialBearH1 = 0;
   double totalBlueSpecialBullH1 = 0;

   for(int i=0; i <= arrayBlueBearH1.Total() - 1;i++)
   {
      if(arrayBlueBearH1.At(i).IsSpecial())
         totalBlueSpecialBearH1 = totalBlueSpecialBearH1 + 1;
   }
   for(int i=0; i <= arrayBlueBullH1.Total() - 1;i++)
   {
      if(arrayBlueBullH1.At(i).IsSpecial())
         totalBlueSpecialBullH1 = totalBlueSpecialBullH1 + 1;
   }

   bool touchBBLong120 = false;
   bool touchBBShort120 = false;
   bool touchBBLong480 = false;
   bool touchBBShort480 = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > BB_120H1.Upper(i) - PointATR(50))
         touchBBLong480 = true;
      if(Bar(i).Low() < BB_120H1.Lower(i) + PointATR(50))
         touchBBShort480 = true;
      if(Bar(i).High() > bb_120M15.Upper(i) - PointATR(30))
         touchBBLong120 = true;
      if(Bar(i).Low() < bb_120M15.Lower(i) + PointATR(30))
         touchBBShort120 = true;
   }

// H4 - D1

   //0
   Create();
   GetLastTest1()._leftLong = BB_120H4.Delta(indexPosition);
   GetLastTest1()._leftShort = BB_120H4.Delta(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 3000;

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H4.Delta(indexPosition);
   GetLastTest1()._leftShort = BB_120H4.Delta(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 3000;
   GetLastTest1()._finish = 6000;

   //2
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverMiddle(2000,indexPosition);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderMiddle(2000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 400;

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //4-5
   Create(2);
   GetLastTest1()._leftLong = BB_120H4.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H4.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //6-7
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   RevertSign();  

   //5
   Create();
   GetLastTest1()._leftLong = BB_120H4.CountBarsOverMA(1000,waveBullH1Length);
   GetLastTest1()._leftShort = BB_120H4.CountBarsUnderMA(1000,waveBearH1Length);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 400;
   GetLastFilter().AddLogicCondLong(arrayBlueBullH1.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBearH1.Total() == 1);

   //8
   Create(1);
   GetLastTest1()._leftLong = BB_120H4.CountBarsUnderLower(500,indexPosition);
   GetLastTest1()._leftShort = BB_120H4.CountBarsOverUpper(500,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 300;

   //9-10
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_100D1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_100D1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 5000;

   //11
   Create(0);
   GetLastTest1()._leftLong = BB_120H4.Lower(10) - BB_120H4.Lower(1);
   GetLastTest1()._leftShort = BB_120H4.Upper(1) - BB_120H4.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   RevertSign();

   //11
   Create(0);
   GetLastTest1()._leftShort = BB_120H4.Upper(1) - BB_120H4.Upper(10);
   GetLastTest1()._leftLong = BB_120H4.Lower(10) - BB_120H4.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   RevertSign();

   //12
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_120H4.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H4.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 4000;

   //15
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H4.Upper(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H4.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 2000;
   GetLastFilter().AddLogicCondLong(BB_120H4.CountBarsOverUpper(1000,indexPosition) <= 10);
   GetLastFilter().AddLogicCondShort(BB_120H4.CountBarsUnderLower(1000,indexPosition) <= 10);

   //16
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H4.Upper(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H4.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 2000;
   GetLastFilter().AddLogicCondLong(BB_120H4.Upper(10) - BB_120H4.Upper(1) > PointATR(50));
   GetLastFilter().AddLogicCondShort(BB_120H4.Lower(1) - BB_120H4.Lower(10) > PointATR(50));

   //19
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H4.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H4.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 2000;
   GetLastFilter().AddLogicCondLong(BB_120H4.CountBarsOverMiddle(500,indexPosition) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H4.CountBarsUnderMiddle(500,indexPosition) == 0);

   //20
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H4.Middle(indexPosition)- BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H4.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 2000;

////////////BBH4+
////////////BB_120H1

   //21-22
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1500;
   GetLastTest1()._finish = 3500;

   //21-22
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1500;

   //25
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(10 + indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H1.Middle(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //26
   Create();
   GetLastTest1()._leftLong = BB_120H1.IndexTouchUpperBottom();
   GetLastTest1()._leftShort = BB_120H1.IndexTouchLowerTop();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 200;

//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLength);
   GetLastTest1()._leftShort = Saw(100,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLength);
   GetLastTest1()._leftShort = Saw(200,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLength);
   GetLastTest1()._leftShort = Saw(500,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLength);
   GetLastTest1()._leftShort = Saw(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLength);
   GetLastTest1()._leftShort = Saw(100,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLength);
   GetLastTest1()._leftShort = Saw(200,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLength);
   GetLastTest1()._leftShort = Saw(500,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLength);
   GetLastTest1()._leftShort = Saw(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 2500;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1000;

   //57
   Create(-1,true);
   GetLastTest1()._leftLong = Saw(indexPosition,1);
   GetLastTest1()._leftShort = Saw(indexPosition,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(indexPosition > 100);
   GetLastFilter().AddLogicCondShort(indexPosition > 100);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 100);
   GetLastFilter().AddLogicCondShort(indexPosition > 100);

////////   /// SAW + ATR + KK
////////   /// RSI Bull Long

   //45
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHigh(blueBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1.5;

   //45
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHigh(blueBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //45
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHighH1(blueBullLength);
   GetLastTest1()._leftShort = RSITouchBBLowH1(blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //46
   Create(7);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBar(200,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBar(200,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1.6;

   //47
   Create(7);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - blueBullLength + 1,blueBullLength);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - blueBearLength + 1,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;

//////// RSI Bull Long
//////// RSI Bear Long

   //48
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(50,1 + indexPosition);
   GetLastTest1()._leftShort = HowManyBullCand(50,1 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //49
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(100,1 + indexPosition);
   GetLastTest1()._leftShort = HowManyBullCand(100,1 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 80;

   //50
   Create(8);
   GetLastTest1()._leftLong = rsiA10gBear;
   GetLastTest1()._leftShort = rsiA10gBull;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //51
   Create(8);
   GetLastTest1()._leftLong = rsiA20gBear;
   GetLastTest1()._leftShort = rsiA20gBull;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 5;


////////// Length

   //52
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBullH1.Total();
   GetLastTest1()._leftShort = arrayBlueBearH1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //53
   Create(9,true);
   GetLastTest1()._leftLong = totalBlueSpecialBullH1;
   GetLastTest1()._leftShort = totalBlueSpecialBearH1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //55
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,indexPosition)) - Bar(1).Low();
   GetLastTest1()._leftShort = Bar(1).High() - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,indexPosition));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 1000;

   //56
   Create(9,true);
   GetLastTest1()._leftLong = waveBullH1Length;
   GetLastTest1()._leftShort = waveBearH1Length;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 3000;

   //57
   Create(9,true);
   GetLastTest1()._leftLong = waveBullH1Length;
   GetLastTest1()._leftShort = waveBearH1Length;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 300;

   //75
   Create(9,true);
   GetLastTest1()._leftLong = waveBullH1Length;
   GetLastTest1()._leftShort = waveBearH1Length;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 2000;
   GetLastFilter().AddLogicCondLong(waveBullH1.ZIndex() >= 2);
   GetLastFilter().AddLogicCondShort(waveBearH1.ZIndex() >= 2);

   //56
   Create(9,true);
   GetLastTest1()._leftLong = arrayWaveBull.Total() > 0 ? ( waveBullInto ? waveBullLength : 0) : 0;
   GetLastTest1()._leftShort = arrayWaveBear.Total() > 0 ? ( waveBearInto ? waveBearLength : 0) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 500;

   //58
   Create(9,true);
   GetLastTest1()._leftLong = waveBullH1.Height();
   GetLastTest1()._leftShort = waveBearH1.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 7000;

   //59
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(!touchBBLong120);
   GetLastFilter().AddLogicCondShort(!touchBBShort120);

   //59
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(!touchBBLong120 && arrayBlueBullH1.Total() >= 2);
   GetLastFilter().AddLogicCondShort(!touchBBShort120 && arrayBlueBearH1.Total() >= 2);

   //60
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0);

   //61
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(bb_120M15.CountBarsOverUpper(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(bb_120M15.CountBarsUnderLower(indexPosition,1) == 0);

   //61
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(bb_120M15.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(bb_120M15.CountBarsUnderMiddle(indexPosition,1) == 0);

   //61
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 140;
   GetLastFilter().AddLogicCondLong(MA_240M15.CountBarsOverMA(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(MA_240M15.CountBarsUnderMA(indexPosition,1) == 0);

   //62
   Create(15,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0 && arrayBlueBullH1.Total() >= 2);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0 && arrayBlueBearH1.Total() >= 2);

   //65
   Create(10,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_120H1.Upper(waveBullH1Length);
   GetLastTest1()._leftShort = BB_120H1.Lower(waveBearH1Length) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;
   GetLastFilter().AddLogicCondLong(arrayBlueBullH1.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayBlueBearH1.Total() == 1);

   //67
   Create(10,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_120H1.Upper(waveBullH1Length);
   GetLastTest1()._leftShort = BB_120H1.Lower(waveBearH1Length) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 6000;

   //73
   Create(13,true);
   GetLastTest1()._leftLong = waveBullH1.NewZIndex();
   GetLastTest1()._leftShort = waveBearH1.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //74
   Create(13,true);
   GetLastTest1()._leftLong = waveBullH1.ZIndex();
   GetLastTest1()._leftShort = waveBearH1.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //76
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;

   //77
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBullH1.ZIndex() >= 2);
   GetLastFilter().AddLogicCondShort(waveBearH1.ZIndex() >= 2);

   //77
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBullH1.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearH1.NewZIndex() >= 3);

   //79
   Create(15,true);
   GetLastTest1()._leftLong = countStopedGreenDayBull;
   GetLastTest1()._leftShort = countStopedGreenDayBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;
   GetLastFilter().AddLogicCondLong(h2Bull > 0);
   GetLastFilter().AddLogicCondShort(h2Bear > 0);

   //80
   Create(15,true);
   GetLastTest1()._leftLong = countStopedGreenDayBull;
   GetLastTest1()._leftShort = countStopedGreenDayBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;
   GetLastFilter().AddLogicCondLong(numberBigWaveOpenBullH1 >= 4 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(numberBigWaveOpenBearH1 >= 4 && h2Bear > 0);

   //87
   Create(16,true);
   GetLastTest1()._leftLong = h2Bull != 0 ? (h2Bull/(h1Bull + DBL_EPSILON)) : 0;
   GetLastTest1()._leftShort = h2Bear != 0 ? (h2Bear/(h1Bear + DBL_EPSILON)) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBull >= 2 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBear >= 2 && h2Bear > 0);

   //87
   Create(16);
   GetLastTest1()._leftLong = h2Bull != 0 ? (h2Bull/(h1Bull + DBL_EPSILON)) : 0;
   GetLastTest1()._leftShort = h2Bear != 0 ? (h2Bear/(h1Bear + DBL_EPSILON)) : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBear == 1 && h2Bear > 0);

   //90
   Create();
   GetLastTest1()._leftLong = countBarsAfterGreenBull;
   GetLastTest1()._leftShort = countBarsAfterGreenBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(!isSpecialBull && countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBear && countStopedGreenDayBear == 1 && h2Bear > 0);

   //90
   Create(-1,true);
   GetLastTest1()._leftLong = countBarsAfterGreenBull;
   GetLastTest1()._leftShort = countBarsAfterGreenBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 60;
   GetLastFilter().AddLogicCondLong(!isSpecialBull && countStopedGreenDayBull >= 2 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBear && countStopedGreenDayBear >= 2 && h2Bear > 0);

   //78
   Create(-1,true);
   GetLastTest1()._leftLong = datetimeNow.day_of_year;
   GetLastTest1()._leftShort = datetimeNow.day_of_year;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 347;
   GetLastTest1()._finish = 366;

   //103
   Create(-1,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(datetimeNow.hour >= 20);
   GetLastFilter().AddLogicCondShort(datetimeNow.hour >= 20);

   SetLevelLong();
   SetLevelShort();

   Create();
   GetLastTest1()._leftLong = iOpen(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iOpen(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iHigh(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iHigh(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iLow(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iLow(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iClose(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iClose(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = (double)iTime(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = (double)iTime(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = position.PriceOpen();
   GetLastTest1()._leftShort = position.PriceOpen();

   for(int i = 0; i < _levelLong.Total(); i++)
   {
      Create();
      GetLastTest1()._leftLong = _levelLong.At(i);
      GetLastTest1()._leftShort = _levelShort.At(i);
   }

   int total = TotalFilter();
   int stop = 0;
//0-80
}
