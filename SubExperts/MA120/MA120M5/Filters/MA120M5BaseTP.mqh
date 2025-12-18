class CMA120M5BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position){};

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CMA120M5BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CMA120M5BaseTP::SetLevelLong()
{
   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M5().Middle(1) + PointATR(i * 100));
   }
}


void CMA120M5BaseTP::SetLevelShort()
{
   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M5().Middle(1) - PointATR(i * 100));
   }
}


void CMA120M5BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   CCustomBB* BB_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWaveBullM5 = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBullM5 = arrayWaveBullM5.At(arrayWaveBullM5.Total() - 1);
   CArrayRed *arrayWaveBearM5 = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBearM5 = arrayWaveBearM5.At(arrayWaveBearM5.Total() - 1);

   CArrayAquaBull *arrayAquaBullM5 = waveBullM5.GetArrayAqua();
   CAquaBull* aquaBullM5 = arrayAquaBullM5.At(arrayAquaBullM5.Total() - 1);
   CArrayAquaBear *arrayAquaBearM5 = waveBearM5.GetArrayAqua();
   CAquaBear* aquaBearM5 = arrayAquaBearM5.At(arrayAquaBearM5.Total() - 1);

   CArrayMABull *arrayBlueBullM5 = waveBullM5.GetArrayBlue();
   CMABull *blueBullM5 = arrayBlueBullM5.At(arrayBlueBullM5.Total() - 1);
   CArrayMABear *arrayBlueBearM5 = waveBearM5.GetArrayBlue();
   CMABear *blueBearM5 = arrayBlueBearM5.At(arrayBlueBearM5.Total() - 1);

   CArrayRed *arrayWaveH1BearM5 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveH1BearM5 = arrayWaveH1BearM5.At(arrayWaveH1BearM5.Total() - 1);
   CArrayRed *arrayWaveH1BullM5 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveH1BullM5 = arrayWaveH1BullM5.At(arrayWaveH1BullM5.Total() - 1);
 
   bool isSpecialBullM5 = false;
   bool isSpecialBearM5 = false;

   int numberBigWaveOpenBullM5 = waveBullM5.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBearM5 = waveBearM5.GetArrayMagenta().NumberWave(indexPosition);

   int countStopedGreenDayBullM5 = waveBullM5.CountStopedGreenDay(indexPosition);
   int countStopedGreenDayBearM5 = waveBearM5.CountStopedGreenDay(indexPosition);

   int waveBullLengthM5 = (waveBullM5 != NULL) ? waveBullM5.Length() : 0;
   int waveBearLengthM5 = (waveBearM5 != NULL) ? waveBearM5.Length() : 0;
   int blueBullLengthM5 = (blueBullM5 != NULL) ? blueBullM5.Length() : 0;
   int blueBearLengthM5 = (blueBearM5 != NULL) ? blueBearM5.Length() : 0;

   int waveBullLengthH1 = (waveH1BullM5 != NULL) ? waveH1BullM5.Length() : 0;
   int waveBearLengthH1 = (waveH1BearM5 != NULL) ? waveH1BearM5.Length() : 0;

   bool waveBullIntoH1 = (waveH1BullM5 != NULL) ? waveH1BullM5.Into() : false;
   bool waveBearIntoH1 = (waveH1BearM5 != NULL) ? waveH1BearM5.Into() : false;

   double rsiA10gShortM5 = RSIAverageLowM5(10,blueBearLengthM5);
   double rsiA10gLongM5 = RSIAverageHighM5(10,blueBullLengthM5);

   int numberBigWaveH1BullM5 = waveH1BullM5.GetArrayMagenta().NumberWave(1);
   int numberBigWaveH1BearM5 = waveH1BearM5.GetArrayMagenta().NumberWave(1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double h1BearM5 = 0;
   double h2BearM5 = 0;
   double h1BullM5 = 0;
   double h2BullM5 = 0;
   int countBarsAfterGreenBullM5 = 0;
   int countBarsAfterGreenBearM5 = 0;

   CGreenDayBullAdvanced *lastGreenDayBullM5 = NULL;
   CGreenDayBearAdvanced *lastGreenDayBearM5 = NULL;

   if(waveBullM5.TotalStopedGreenDays() > 0 && countStopedGreenDayBullM5 >= 1)
   {
      lastGreenDayBullM5 = waveBullM5.GetGreenDay(waveBullM5.TotalStopedGreenDays() - 1);
      isSpecialBullM5 = lastGreenDayBullM5.GetContinue().IsSpecial();
      h1BullM5 = (lastGreenDayBullM5.GetIsStart() && lastGreenDayBullM5.GetIsFinish()) ? lastGreenDayBullM5.H1() : 0;
      h2BullM5 = (lastGreenDayBullM5.GetIsStart() && lastGreenDayBullM5.GetIsFinish()) ? lastGreenDayBullM5.H2() : 0;
      countBarsAfterGreenBullM5 = Bars(_Symbol,PERIOD_M5,lastGreenDayBullM5.dtStopGreenDay,TimeCurrent());
   }

   if(waveBearM5.TotalStopedGreenDays() > 0 && countStopedGreenDayBearM5 >= 1)
   {
      lastGreenDayBearM5 = waveBearM5.GetGreenDay(waveBearM5.TotalStopedGreenDays() - 1);
      isSpecialBearM5 = lastGreenDayBearM5.GetContinue().IsSpecial();
      h1BearM5 = (lastGreenDayBearM5.GetIsStart() && lastGreenDayBearM5.GetIsFinish()) ? lastGreenDayBearM5.H1() : 0;
      h2BearM5 = (lastGreenDayBearM5.GetIsStart() && lastGreenDayBearM5.GetIsFinish()) ? lastGreenDayBearM5.H2() : 0;
      countBarsAfterGreenBearM5 = Bars(_Symbol,PERIOD_M5,lastGreenDayBearM5.dtStopGreenDay,TimeCurrent());
   }

   double totalBlueSpecialBearM5 = 0;
   double totalBlueSpecialBullM5 = 0;
   for(int i = 0; i <= arrayBlueBearM5.Total() - 1;i++)
   {
      if(arrayBlueBearM5.At(i).IsSpecial())
         totalBlueSpecialBearM5 = totalBlueSpecialBearM5 + 1;
   }
   for(int i = 0; i <= arrayBlueBullM5.Total() - 1;i++)
   {
      if(arrayBlueBullM5.At(i).IsSpecial())
         totalBlueSpecialBullM5 = totalBlueSpecialBullM5 + 1;
   }

   double totalAquaSpecialBearM5 = 0;
   double totalAquaSpecialBullM5 = 0;
   for(int i = 0; i <= arrayAquaBearM5.Total() - 1;i++)
   {
      if(arrayAquaBearM5.At(i).IsSpecial())
         totalAquaSpecialBearM5 = totalAquaSpecialBearM5 + 1;
   }
   for(int i = 0; i <= arrayAquaBullM5.Total() - 1;i++)
   {
      if(arrayAquaBullM5.At(i).IsSpecial())
         totalAquaSpecialBullM5 = totalAquaSpecialBullM5 + 1;
   }

   double maxMAProfitShortM5 = 0;
   double maxMAProfitLongM5 = 0;
   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
   {
      maxMAProfitLongM5 = MathMax(maxMAProfitLongM5, iHigh(_Symbol, PERIOD_M5,i) - MA_240_M5.MA(indexPosition));
      maxMAProfitShortM5 = MathMax(maxMAProfitShortM5, MA_240_M5.MA(indexPosition) - iLow(_Symbol, PERIOD_M5,i));
   }

   bool touchBBShort = false;
   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar_M5(i).High() > BB_120_M5.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar_M5(i).Low() < BB_120_M5.Lower(i) + PointATR(30))
         touchBBShort = true;
   }


   //0
   Create(0,true);
   GetLastTest1()._leftLong = waveBearLengthM5;
   GetLastTest1()._leftShort = waveBullLengthM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //1-2
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Upper(indexPosition) - BB_120_M5.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Upper(indexPosition) - BB_120_M5.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;
   RevertSign();

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120_M5.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //4
   Create(0);
   GetLastTest1()._leftLong = BB_120_M5.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_120_M5.CountBarsOverMiddle(400,indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsUnderMiddle(400,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_120_M5.CountBarsOverMA(1000,waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsUnderMA(1000,waveBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120_M5.CountBarsOverMA(300,waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.CountBarsUnderMA(300,waveBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //8
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //9
   Create(0,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //10
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //11-12
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - BB_100D1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_100D1.Middle(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //13
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //14-15
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //16-17
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._leftShort = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //18-19
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //20
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //21
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(900,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(900,indexPosition) <= 4);

   //22
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(400,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(400,indexPosition) <= 4);

   //23
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.Upper(10) - BB_120H1.Upper(1) > PointATR(40));
   GetLastFilter().AddLogicCondShort(BB_120H1.Lower(1) - BB_120H1.Lower(10) > PointATR(40));

   //24
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1BearM5 == 1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1BullM5 == 1);

   //25
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1BearM5 >= 2);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1BullM5 >= 2);

   //26
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(300,indexPosition) <= 5);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(300,indexPosition) <= 5);

   //27
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition)- BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;

////////////BBH1+
////////////bb_120

   //28
   Create(2);
   GetLastTest1()._leftLong = BB_120_M5.Upper(indexPosition) - BB_120_M5.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Upper(indexPosition) - BB_120_M5.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 2000;

   //29-30
   Create();
   GetLastTest1()._leftLong = BB_120_M5.Middle(10 + indexPosition) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - BB_120_M5.Middle(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

//////////MA_240_M5
//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(100,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(200,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(500,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(1000,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(100,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(200,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(500,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLengthM5);
   GetLastTest1()._leftShort = Saw(1000,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM5,PERIOD_M5);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM5,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 2500;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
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
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

////////   /// SAW + ATR + KK
////////   /// RSI BullM5 Long

   //49-50
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHighM5(blueBullLengthM5);
   GetLastTest1()._leftShort = RSITouchBBLowM5(blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 4;
   RevertSign();

   //51-52
   Create(7);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBarM5(80,waveBullM5.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBarM5(80,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 3;
   RevertSign();

   //53-54
   Create(7);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBarM5(waveBullM5.IndexHigh() - blueBullLengthM5 + 1,blueBullLengthM5);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBarM5(waveBearM5.IndexLow() - blueBearLengthM5 + 1,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;
   RevertSign();

////////   /// RSI BullM5 Long
////////   /// RSI BearM5 Long

   //56
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(50,blueBullLengthM5);
   GetLastTest1()._leftShort = HowManyBullCand(50,blueBearLengthM5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //58
   Create(8);
   GetLastTest1()._leftLong = rsiA10gLongM5;
   GetLastTest1()._leftShort = rsiA10gShortM5;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

////////// Length

   //59
   Create(9,true);
   GetLastTest1()._leftLong = arrayAquaBullM5.Total();
   GetLastTest1()._leftShort = arrayAquaBearM5.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //60
   Create(9,true);
   GetLastTest1()._leftLong = totalAquaSpecialBullM5;
   GetLastTest1()._leftShort = totalAquaSpecialBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //61
   Create(9,true);
   GetLastTest1()._leftLong = totalBlueSpecialBullM5;
   GetLastTest1()._leftShort = totalBlueSpecialBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //62
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBullM5.Total();
   GetLastTest1()._leftShort = arrayBlueBearM5.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBullM5.Total() == 2);
   GetLastFilter().AddLogicCondShort(arrayAquaBearM5.Total() == 2);

   //63
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBullM5.Total();
   GetLastTest1()._leftShort = arrayBlueBearM5.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBullM5.Total() >= 3);
   GetLastFilter().AddLogicCondShort(arrayAquaBearM5.Total() >= 3);

   //64
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,indexPosition)) -  Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close() - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,indexPosition));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;

   //65
   Create(10,true);
   GetLastTest1()._leftLong = waveBullLengthM5;
   GetLastTest1()._leftShort = waveBearLengthM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(10,true);
   GetLastTest1()._leftLong = waveBullM5.Height();
   GetLastTest1()._leftShort = waveBearM5.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //67
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLengthM5;
   GetLastTest1()._leftShort = blueBearLengthM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(BB_120_M5.CountBarsOverMiddle(indexPosition,1) <= 1);
   GetLastFilter().AddLogicCondShort(BB_120_M5.CountBarsUnderMiddle(indexPosition,1) <= 1);

   //68
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLengthM5;
   GetLastTest1()._leftShort = blueBearLengthM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(BB_120_M5.CountBarsOverMiddle(indexPosition,1) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120_M5.CountBarsUnderMiddle(indexPosition,1) <= 4);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(indexPosition,1) == 0);

   //69
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,5);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,5) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //70
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,3);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,3) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //71
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M5,waveBullM5.IndexHigh()) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M5.Middle(indexPosition) - iLow(_Symbol,PERIOD_M5,waveBearM5.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;

   //72
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - BB_120_M5.Upper(waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.Lower(waveBearLengthM5) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM5 == 0);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM5 == 0);

   //73
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - BB_120_M5.Upper(waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.Lower(waveBearLengthM5) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM5 == 1);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM5 == 1);

   //74
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M5.Middle(indexPosition) - BB_120_M5.Upper(waveBullLengthM5);
   GetLastTest1()._leftShort = BB_120_M5.Lower(waveBearLengthM5) - BB_120_M5.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM5 >= 2);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM5 >= 2);

   //80
   Create(11,true);
   GetLastTest1()._leftLong = waveBullM5.NewZIndex();
   GetLastTest1()._leftShort = waveBearM5.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //81
   Create(11,true);
   GetLastTest1()._leftLong = waveBullM5.ZIndex();
   GetLastTest1()._leftShort = waveBearM5.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //82
   Create(11,true);
   GetLastTest1()._leftLong = waveBullLengthM5;
   GetLastTest1()._leftShort = waveBearLengthM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullM5.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearM5.NewZIndex() >= 3);

   //83
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //84
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(waveBullM5.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearM5.NewZIndex() >= 3);

   //85
   Create();
   GetLastTest1()._leftLong = h1BullM5;
   GetLastTest1()._leftShort = h1BearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBullM5 == 1 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBearM5 == 1 && h2BearM5 > 0);

   //86
   Create();
   GetLastTest1()._leftLong = h1BullM5;
   GetLastTest1()._leftShort = h1BearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBullM5 >= 2 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBearM5 >= 2 && h2BearM5 > 0);

   //87
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM5 < 0.7 * h1BullM5 && countStopedGreenDayBullM5 == 1 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM5 < 0.7 * h1BearM5 && countStopedGreenDayBearM5 == 1 && h2BearM5 > 0);

   //89
   Create(13);
   GetLastTest1()._leftLong = countStopedGreenDayBullM5;
   GetLastTest1()._leftShort = countStopedGreenDayBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM5 > 0);

   //91
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM5 < 0.7 * h1BullM5 && countStopedGreenDayBullM5 == 1 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM5 < 0.7 * h1BearM5 && countStopedGreenDayBearM5 == 1 && h2BearM5 > 0);

   //92
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM5 > 0.7 * h1BullM5 && countStopedGreenDayBullM5 == 1 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM5 > 0.7 * h1BearM5 && countStopedGreenDayBearM5 == 1 && h2BearM5 > 0);

   //95
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM5 > 0 && countStopedGreenDayBullM5 >= 2);
   GetLastFilter().AddLogicCondShort(h2BearM5 > 0 && countStopedGreenDayBearM5 >= 2);

   //96
   Create(13);
   GetLastTest1()._leftLong = h2BullM5/(h1BullM5 + DBL_EPSILON);
   GetLastTest1()._leftShort = h2BearM5/(h1BearM5 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2BullM5 > 0 && countStopedGreenDayBullM5 == 1);
   GetLastFilter().AddLogicCondShort(h2BearM5 > 0 && countStopedGreenDayBearM5 == 1);

   //99
   Create(13,true);
   GetLastTest1()._leftLong = h2BullM5/(h1BullM5 + DBL_EPSILON);
   GetLastTest1()._leftShort = h2BearM5/(h1BearM5 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2BullM5 > 0 && countStopedGreenDayBullM5 >= 2);
   GetLastFilter().AddLogicCondShort(h2BearM5 > 0 && countStopedGreenDayBearM5 >= 2);

   //100
   Create();
   GetLastTest1()._leftLong = countBarsAfterGreenBullM5;
   GetLastTest1()._leftShort = countBarsAfterGreenBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(!isSpecialBullM5 && h1BullM5 > PointATR(300) && countStopedGreenDayBullM5 == 1 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBearM5 && h1BearM5 > PointATR(300) && countStopedGreenDayBearM5 == 1 && h2BearM5 > 0);

   //101
   Create(-1,true);
   GetLastTest1()._leftLong = countBarsAfterGreenBullM5;
   GetLastTest1()._leftShort = countBarsAfterGreenBearM5;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 60;
   GetLastFilter().AddLogicCondLong(!isSpecialBullM5 && h1BullM5 > PointATR(300) && countStopedGreenDayBullM5 >= 2 && h2BullM5 > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBearM5 && h1BearM5 > PointATR(300) && countStopedGreenDayBearM5 >= 2 && h2BearM5 > 0);

   //102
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
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 120;
   GetLastFilter().AddLogicCondLong(datetimeNow.hour >= 20);
   GetLastFilter().AddLogicCondShort(datetimeNow.hour >= 20);

   //int total = Total();
   //int stop = 0;
}


//void CMA120M5BaseTP::CreateAndAdd_P2()
//{
//   int indexPosition = iBarShift(_Symbol,PERIOD_M5,_position.Time());
//
//   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
//   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
//   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
//
//   CArrayRed *arrayWaveBullM5 = ExtExpert.arrayWaveBullM5;
//   CRedBullM5 *waveBullM5 = arrayWaveBullM5.At(arrayWaveBullM5.Total() - 1);
//
//   CArrayAquaBullM5 *arrayAquaBullM5 = waveBullM5.GetArrayAqua();
//   CAquaBull* aquaBullM5 = arrayAquaBullM5.At(arrayAquaBullM5.Total() - 1);
//
//   CArrayRed *arrayWaveBearM5 = ExtExpert.arrayWaveBearM5;
//   CRedBearM5 *waveBearM5 = arrayWaveBearM5.At(arrayWaveBearM5.Total() - 1);
//
//   CArrayAquaBearM5 *arrayAquaBearM5 = waveBearM5.GetArrayAqua();
//   CAquaBear* aquaBearM5 = arrayAquaBearM5.At(arrayAquaBearM5.Total() - 1);
//
//   CArrayMABullM5 *arrayBlueBullM5 = waveBullM5.GetArrayBlue();
//   CMABullM5 *blueBullM5 = arrayBlueBullM5.At(arrayBlueBullM5.Total() - 1);
//
//   CArrayMABearM5 *arrayBlueBearM5 = waveBearM5.GetArrayBlue();
//   CMABearM5 *blueBearM5 = arrayBlueBearM5.At(arrayBlueBearM5.Total() - 1);
//
//   double rsiOpentoNowBullM5 = RSIBull(indexPosition + 1,1);
//   double rsiOpentoNowBearM5 = RSIBear(indexPosition + 1,1);
//
//   double maxMAProfitLongM5 = 0;
//   double maxMAProfitShortM5 = 0;
//   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
//   {
//      maxMAProfitLongM5 = MathMax(maxMAProfitLongM5, iHigh(_Symbol, PERIOD_M5,i) - MA_240.MA(indexPosition));
//      maxMAProfitShortM5 = MathMax(maxMAProfitShortM5, MA_240.MA(indexPosition) - iLow(_Symbol, PERIOD_M5,i));
//
//   }
//
//   int blueBullLengthM5 = (blueBullM5 != NULL) ? blueBullM5.Length() : 0;
//   int blueBearLengthM5 = (blueBearM5 != NULL) ? blueBearM5.Length() : 0;
//
//   //104
//   Create(14,true);
//   GetLastTest1()._leftLong = blueBullLength;
//   GetLastTest1()._leftShort = blueBearLength;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = arrayBlueBullM5.Total();
//   GetLastTest2()._leftShort = arrayBlueBearM5.Total();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 0;
//   GetLastTest2()._finish = 9;
//   GetLastFilter().AddLogicCondLong(BB_120_M5.CountBarsOverUpper(indexPosition,1) <= 1);
//   GetLastFilter().AddLogicCondShort(BB_120_M5.CountBarsUnderLower(indexPosition,1) <= 1);
//
//   //105
//   Create(14,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 80;
//
//   GetLastTest2()._leftLong = maxMAProfitLongM5;
//   GetLastTest2()._leftShort = maxMAProfitShortM5;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 100;
//   GetLastTest2()._finish = 600;
//
//   //107
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBullM5;
//   GetLastTest2()._leftShort = rsiOpentoNowBearM5;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//
//   //108
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 60;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBullM5;
//   GetLastTest2()._leftShort = rsiOpentoNowBearM5;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//   GetLastFilter().AddLogicCondLong(BB_120_M5.CountBarsOverUpper(blueBullLengthM5,1) <= 1);
//   GetLastFilter().AddLogicCondShort(BB_120_M5.CountBarsUnderLower(blueBearLengthM5,1) <= 1);
//
//   //109
//   Create(16,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 50;
//   GetLastTest1()._finish = 110;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(1) - BB_120_M5.Middle(blueBullLengthM5);
//   GetLastTest2()._leftShort = BB_120_M5.Middle(blueBearLengthM5) - BB_120H1.Lower(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //110
//   Create(16,true);
//   GetLastTest1()._leftLong = waveBullM5.NewZIndex();
//   GetLastTest1()._leftShort = waveBearM5.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLengthM5) - BB_120_M5.Middle(blueBullLengthM5);
//   GetLastTest2()._leftShort = BB_120_M5.Middle(blueBearLengthM5) - BB_120H1.Lower(blueBullLengthM5);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //111
//   Create(16,true);
//   GetLastTest1()._leftLong = arrayBlueBullM5.Total();
//   GetLastTest1()._leftShort = arrayBlueBearM5.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLengthM5) - BB_120_M5.Middle(blueBullLengthM5);
//   GetLastTest2()._leftShort = BB_120_M5.Middle(blueBearLengthM5) - BB_120H1.Lower(blueBullLengthM5);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //112
//   Create(-1,true);
//   GetLastTest1()._leftLong = arrayBlueBullM5.Total();
//   GetLastTest1()._leftShort = arrayBlueBearM5.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1;
//   GetLastTest1()._finish = 10;
//
//   GetLastTest2()._leftLong = waveBullM5.NewZIndex();
//   GetLastTest2()._leftShort = waveBearM5.NewZIndex();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1;
//   GetLastTest2()._finish = 10;
//
//   //113
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBullM5.ZIndex();
//   GetLastTest1()._leftShort = waveBearM5.ZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120_M5.Delta(1);
//   GetLastTest2()._leftShort = BB_120_M5.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //114
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBullM5.NewZIndex();
//   GetLastTest1()._leftShort = waveBearM5.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120_M5.Delta(1);
//   GetLastTest2()._leftShort = BB_120_M5.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //116
//   Create();
//   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBullM5.IndexHighM5() - blueBullLengthM5 + 1,blueBullLengthM5);
//   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBearM5.IndexLowM5() - blueBearLengthM5 + 1,blueBearLengthM5);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 2.5;
//
//   GetLastTest2()._leftLong = RSiLow(100,waveBullM5.IndexHighM5() + 1);
//   GetLastTest2()._leftShort = RSiHigh(100,waveBearM5.IndexLowM5() + 1);
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 2;
//
//   //117
//   Create(2,true);
//   GetLastTest1()._leftLong = RSITouchBBHighM5(blueBullLengthM5);
//   GetLastTest1()._leftShort = RSITouchBBLowM5(blueBearLengthM5);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 6;
//
//   GetLastTest2()._leftLong = BB_120_M5.Delta(blueBullLengthM5);
//   GetLastTest2()._leftShort = BB_120_M5.Delta(blueBearLengthM5);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //int total = Total();
//   //int stop = 0;
//}
